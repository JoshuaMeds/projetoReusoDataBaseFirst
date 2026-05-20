package com.example.locatehub2;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.hibernate.annotations.ColumnDefault;

import java.math.BigDecimal;

@Getter
@Setter
@Entity
@Table(name = "ativo")
public class Ativo {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @Column(name = "titulo", nullable = false)
    private String titulo;

    @Lob
    @Column(name = "descricao")
    private String descricao;

    @Column(name = "valor_diaria", nullable = false, precision = 19, scale = 2)
    private BigDecimal valorDiaria;

    @ColumnDefault("1")
    @Column(name = "disponivel")
    private Boolean disponivel;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "dono_id", nullable = false)
    private UserLocador dono;

    @Column(name = "tipo", nullable = false, length = 31)
    private String tipo;


}