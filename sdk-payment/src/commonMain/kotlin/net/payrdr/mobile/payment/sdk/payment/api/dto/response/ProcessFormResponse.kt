package net.payrdr.mobile.payment.sdk.payment.api.dto.response

import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

/**
 * Response from `processform.do` / `processBindingForm.do`.
 *
 * If [requiresThreeDs2] the gateway started a 3DS2 flow (3DS Method, then AReq), which this SDK does not run.
 * [PaymentFlowController] surfaces this as `SdkNotConfiguredException`.
 *
 * If [acsUrl] is non-null (and [threeDSMethodURL] is null) — 3DS v1 web challenge is required.
 * If [error] is set the gateway refused the payment outright, still with `errorCode` 0
 * (e.g. `DATA_INPUT_ERROR`). Otherwise the payment is frictionless and will be finalized by polling
 * `getFinishedPaymentInfo`.
 *
 * @property threeDSMethodURL the card's ACS collects the browser data here; present only when the ACS has a 3DS Method
 * @property threeDSMethodURLServer the gateway's 3DS Server collects the browser data here, for every 3DS2 card
 * @property threeDSServerTransId the 3DS Server's id of the 3DS2 transaction
 * @property is3DSVer2 the card goes through 3DS2; false when the merchant may run it as 3DS1 (an ordinary challenge)
 * @property error refusal reason in the gateway's words
 * @property displayErrorMessage the same reason worded for the payer, when the gateway provides it
 * @property errorTypeName refusal category, e.g. `DATA_INPUT_ERROR`
 */
@Serializable
internal data class ProcessFormResponse(
    val errorCode: Int = 0,
    val acsUrl: String? = null,
    val paReq: String? = null,
    val termUrl: String? = null,
    @SerialName("threeDSMethodURL")
    val threeDSMethodURL: String? = null,
    @SerialName("threeDSMethodURLServer")
    val threeDSMethodURLServer: String? = null,
    @SerialName("threeDSServerTransId")
    val threeDSServerTransId: String? = null,
    @SerialName("is3DSVer2")
    val is3DSVer2: Boolean? = null,
    val error: String? = null,
    val displayErrorMessage: String? = null,
    val errorTypeName: String? = null,
) {
    /**
     * The gateway answered with the first step of 3DS2 instead of a challenge. [threeDSMethodURL] alone is not enough:
     * an ACS without a 3DS Method leaves it out, and the order then waits in `TDS_VER2_SEND_3DS_METHOD_URL` while the
     * answer reads as a frictionless payment. A 3DS1 challenge (with `paReq`) is never one.
     */
    val requiresThreeDs2: Boolean
        get() =
            paReq == null &&
                (is3DSVer2 == true || threeDSMethodURL != null || threeDSMethodURLServer != null || threeDSServerTransId != null)
}
