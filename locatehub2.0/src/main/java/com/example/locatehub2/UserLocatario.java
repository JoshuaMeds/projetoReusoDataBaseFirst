package com.example.locatehub2;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

@Getter
@Setter
@Entity
@Table(name = "user_locatario")
public class UserLocatario {
    @Id
    @Column(name = "id", nullable = false)
    private Long id;

    @MapsId
    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    @JoinColumn(name = "id", nullable = false)
    private UserAccount userAccount;

    @Column(name = "forma_pagamento_principal")
    private String formaPagamentoPrincipal;

    @ColumnDefault("0")
    @Column(name = "total_alugueis_realizados")
    private Integer totalAlugueisRealizados;


}