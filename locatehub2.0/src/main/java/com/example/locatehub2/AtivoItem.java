package com.example.locatehub2;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.ColumnDefault;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

import java.math.BigDecimal;

@Getter
@Setter
@Entity
@Table(name = "ativo_item")
public class AtivoItem {
    @Id
    @Column(name = "ativo_id", nullable = false)
    private Long id;

    @MapsId
    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    @JoinColumn(name = "ativo_id", nullable = false)
    private Ativo ativo;

    @ColumnDefault("0")
    @Column(name = "caucao")
    private Boolean caucao;

    @ColumnDefault("0.00")
    @Column(name = "valor_caucao", precision = 19, scale = 2)
    private BigDecimal valorCaucao;


}