package com.flashsale.common.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ErrorDetail {

    private String field;
    private Object rejectedValue;
    private String message;
    private String errorCode;

    public static ErrorDetail of(String field, Object rejectedValue, String message) {
        return ErrorDetail.builder()
                .field(field)
                .rejectedValue(rejectedValue)
                .message(message)
                .build();
    }

    public static ErrorDetail of(String errorCode, String message) {
        return ErrorDetail.builder()
                .errorCode(errorCode)
                .message(message)
                .build();
    }

}
