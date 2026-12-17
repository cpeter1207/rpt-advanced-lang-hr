no-links =
    .text = NEMA VEZA
    .tts = Nema veza
    .morse = NEMA VEZA

incoming-text =
    .text = { $source } kaže: { $body }
    .tts = { $kind ->
        [node] Čvor { $source } kaže: { $body }
       *[callsign] { $source } kaže: { $body }
        }
    .morse = { $source } KAZE { $body }

peer-connected-local =
    .text = { $peer } je povezan
    .tts = { $peer } je povezan
    .morse = { $peer } POVEZAN

peer-disconnected-local =
    .text = { $peer } je odspojen
    .tts = { $peer } je odspojen
    .morse = { $peer } ODSPOJEN

link-status =
    .text = { $count ->
        [1] VEZA { $peer } { $mode ->
            [transceive] PREDAJA PRIJAM
            [monitor] SLUSANJE
           *[local] LOKALNO
        }
       *[other] { $count } VEZA { $peer } { $mode ->
            [transceive] PREDAJA PRIJAM
            [monitor] SLUSANJE
           *[local] LOKALNO
        }
    }
    .tts = { $count ->
        [1] Veza s { $peer }, { $mode ->
            [transceive] predaja i prijam
            [monitor] samo slušanje
           *[local] lokalno
        }
       *[other] Broj veza: { $count }. { $peer }, { $mode ->
            [transceive] predaja i prijam
            [monitor] samo slušanje
           *[local] lokalno
        }
    }
    .morse = { $count ->
        [1] VEZA { $peer } { $mode ->
            [transceive] PREDAJA PRIJAM
            [monitor] SLUSANJE
           *[local] LOKALNO
        }
       *[other] { $count } VEZA { $peer } { $mode ->
            [transceive] PREDAJA PRIJAM
            [monitor] SLUSANJE
           *[local] LOKALNO
        }
    }

last-keyed-none =
    .text = NEMA PREDAJE
    .tts = Nijedna postaja još nije predavala
    .morse = NEMA PREDAJE

last-keyed =
    .text = ZADNJI TX { $peer }
    .tts = Zadnji je predavao čvor { $peer }
    .morse = ZADNJI TX { $peer }

peer-connected-third-party =
    .text = { $first } POVEZAN S { $second }
    .tts = { $first } je povezan s { $second }
    .morse = { $first } POVEZAN S { $second }

peer-disconnected-third-party =
    .text = { $first } ODSPOJEN OD { $second }
    .tts = Veza između { $first } i { $second } je prekinuta
    .morse = { $first } ODSPOJEN OD { $second }

day-of-week =
    .text = { $day ->
        [sunday] Nedjelja
        [monday] Ponedjeljak
        [tuesday] Utorak
        [wednesday] Srijeda
        [thursday] Četvrtak
        [friday] Petak
        *[saturday] Subota
    }
    .tts = { $day ->
        [sunday] Nedjelja
        [monday] Ponedjeljak
        [tuesday] Utorak
        [wednesday] Srijeda
        [thursday] Četvrtak
        [friday] Petak
        *[saturday] Subota
    }
    .morse = { $day ->
        [sunday] NEDJELJA
        [monday] PONEDJELJAK
        [tuesday] UTORAK
        [wednesday] SRIJEDA
        [thursday] CETVRTAK
        [friday] PETAK
        *[saturday] SUBOTA
    }

greeting-morning =
    .text = Dobro jutro
    .tts = Dobro jutro
    .morse = DOBRO JUTRO

greeting-afternoon =
    .text = Dobar dan
    .tts = Dobar dan
    .morse = DOBAR DAN

greeting-evening =
    .text = Dobra večer
    .tts = Dobra večer
    .morse = DOBRA VECER

time-announcement =
    .text = { $greeting_text }. Sada je { $time }.
    .tts = { $greeting_tts }. Sada je { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [dvanaest] { $period ->
                [am] ponoć
               *[pm] podne
            }
           *[other] { $hour }{ $join }točno{ $join }{ $period ->
                [am] A M
               *[pm] P M
            }
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }i{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekunda
                [one] sekunda
                [few] sekunde
               *[other] sekundi
            }
           *[no] { "" }
        }{ $join }{ $period ->
            [am] A M
           *[pm] P M
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [nula] ponoć
            [dvanaest] podne
           *[other] { $hour }{ $join }točno
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }i{ $join }{ $second }{ $join }{ $second_number ->
                [1] sekunda
                [one] sekunda
                [few] sekunde
               *[other] sekundi
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = nula{ $join }{ $number ->
        [0] nula
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] nula
        [1] jedan
        [2] dva
        [3] tri
        [4] četiri
        [5] pet
        [6] šest
        [7] sedam
        [8] osam
        [9] devet
        [10] deset
        [11] jedanaest
        [12] dvanaest
        [13] trinaest
        [14] četrnaest
        [15] petnaest
        [16] šesnaest
        [17] sedamnaest
        [18] osamnaest
        [19] devetnaest
        [20] dvadeset
        [21] dvadeset jedan
        [22] dvadeset dva
        [23] dvadeset tri
        [24] dvadeset četiri
        [25] dvadeset pet
        [26] dvadeset šest
        [27] dvadeset sedam
        [28] dvadeset osam
        [29] dvadeset devet
        [30] trideset
        [31] trideset jedan
        [32] trideset dva
        [33] trideset tri
        [34] trideset četiri
        [35] trideset pet
        [36] trideset šest
        [37] trideset sedam
        [38] trideset osam
        [39] trideset devet
        [40] četrdeset
        [41] četrdeset jedan
        [42] četrdeset dva
        [43] četrdeset tri
        [44] četrdeset četiri
        [45] četrdeset pet
        [46] četrdeset šest
        [47] četrdeset sedam
        [48] četrdeset osam
        [49] četrdeset devet
        [50] pedeset
        [51] pedeset jedan
        [52] pedeset dva
        [53] pedeset tri
        [54] pedeset četiri
        [55] pedeset pet
        [56] pedeset šest
        [57] pedeset sedam
        [58] pedeset osam
        [59] pedeset devet
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Čvor,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Sada je { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatura: { $temperature }
    .tts = Temperatura je { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label }: nije dostupno
    .tts = { $label } nije dostupno.
    .morse = { $label } NIJE DOSTUPNO

site-query-unavailable =
    .text = Zatraženo mjerenje nije dostupno
    .tts = Zatraženo mjerenje nije dostupno.
    .morse = MJERENJE NIJE DOSTUPNO

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label }: aktivno
    .tts = Aktivno: { $label }.
    .morse = { $label } AKTIVNO

site-input-inactive =
    .text = { $label }: neaktivno
    .tts = Neaktivno: { $label }.
    .morse = { $label } NEAKTIVNO

site-unit-volts =
    .text = volti
    .tts = volti
    .morse = V

site-unit-amps =
    .text = amperi
    .tts = amperi
    .morse = A

site-unit-celsius =
    .text = stupnjevi Celzija
    .tts = stupnjevi Celzija
    .morse = C

site-unit-watts =
    .text = vati
    .tts = vati
    .morse = W

site-unit-joules =
    .text = džuli
    .tts = džuli
    .morse = J

site-unit-rpm =
    .text = okr/min
    .tts = okretaja u minuti
    .morse = okr/min

site-unit-percent =
    .text = posto
    .tts = posto
    .morse = POSTO

loop-rejected =
    .text = Veza s čvorom { $node } odbijena: nastala bi petlja
    .tts = Veza s { $node } odbijena kako ne bi nastala petlja.
    .morse = VEZA { $node } ODBIJENA PETLJA

remote-command-unsupported =
    .text = Čvor { $node } ne podržava daljinske naredbe
    .tts = { $node } ne podržava daljinske naredbe.
    .morse = Cvor { $node } ne podrzava daljinske naredbe

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] čvor { $node } { $callsign }
       *[node] čvor { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] čvor { $node } { $callsign }
       *[node] čvor { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] CVOR { $node } { $callsign }
       *[node] CVOR { $node }
    }

priority-group-selected =
    .text = { $group }: čvor { $peer } povezan
    .tts = { $group }. Čvor { $peer } povezan.
    .morse = { $group } CVOR { $peer } POVEZAN

priority-group-unavailable =
    .text = { $group } NIJE DOSTUPNO
    .tts = { $group } nije dostupno.
    .morse = { $group } NIJE DOSTUPNO

scheduled-link-change =
    .text = { $direction ->
        [connect] Povezivanje s { $target } za { $time_remaining }
       *[disconnect] Prekid veze s { $target } za { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] VEZA { $target } ZA { $time_remaining }
       *[disconnect] PREKID { $target } ZA { $time_remaining }
        }

repeater-timed-out =
    .text = Vrijeme predaje repetitora isteklo je nakon { $duration }.
    .tts = Vrijeme predaje repetitora isteklo je nakon { $duration }.
    .morse = VRIJEME TX ISTEKLO NAKON { $duration }

repeater-timeout-cleared =
    .text = Vremensko ograničenje predaje repetitora poništeno.
    .tts = Vremensko ograničenje predaje repetitora poništeno.
    .morse = OGRANICENJE TX PONISTENO

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mjesec
            [few] { $count } mjeseca
           *[other] { $count } mjeseci
            }
        [week] { $count ->
            [one] { $count } tjedan
            [few] { $count } tjedna
           *[other] { $count } tjedana
            }
        [day] { $count ->
            [one] { $count } dan
            [few] { $count } dana
           *[other] { $count } dana
            }
        [hour] { $count ->
            [one] { $count } sat
            [few] { $count } sata
           *[other] { $count } sati
            }
        [minute] { $count ->
            [one] { $count } minuta
            [few] { $count } minute
           *[other] { $count } minuta
            }
       *[second] { $count ->
            [one] { $count } sekunda
            [few] { $count } sekunde
           *[other] { $count } sekundi
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } i { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Vršna razina { $peak_dbfs } dBFS. Efektivna razina { $rms_dbfs } dBFS.
    .tts = Vršna razina { $peak_dbfs } dBFS. Efektivna razina { $rms_dbfs } dBFS.
    .morse = VRH { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = nema znamenki
    .tts = nema znamenki
    .morse = NEMA ZNAMENKI
pad-test-overflow =
    .text = previše znamenki
    .tts = previše znamenki
    .morse = PREVISE ZNAMENKI
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] zvjezdica
        [pound] ljestve
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ZVJEZDICA
        [pound] LJESTVE
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Daljinska naredba izvršena.
    .morse = DALJINSKI OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Udaljena radijska postaja je zauzeta. Pokušajte ponovo.
        [stopped] Udaljena radijska postaja nije dostupna.
        [stale_source] Daljinska naredba otkazana.
       *[rejected] Daljinska naredba nije uspjela. Pogreška { $code }.
        }
    .morse = DALJINSKI { $reason ->
        [busy] ZAUZETO
        [stopped] STOP
        [stale_source] OTKAZ
       *[rejected] POGRESKA { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] herca
        [2] milivata
        [3] D C S
        [4] decibela
        [5] riječi u minuti
        [6] omjer
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] OMJER
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Prijamna frekvencija
        [2] Predajna frekvencija
        [3] Način rada
        [4] Širina propusnog pojasa
        [5] Prijamni V F O
        [6] Predajni V F O
        [7] Odvojene frekvencije
        [8] Pomak repetitora
        [9] Fino ugađanje prijama
        [10] Fino ugađanje predaje
        [11] Predajna snaga
        [12] Predajni C T C S S
        [13] Prijamni C T C S S
        [14] Predajni D C S
        [15] Prijamni D C S
        [16] Kodiranje C T C S S
        [17] Dekodiranje C T C S S
        [20] Tipka za predaju
        [21] Detekcija nositelja
        [100] Pojačanje zvuka
        [101] Radiofrekvencijsko pojačanje
        [102] Pojačanje mikrofona
        [103] Prigušivač šuma
        [104] Kompresija
        [105] Automatska regulacija pojačanja
        [106] Pomak međufrekvencije
        [107] Pretpojačalo
        [108] Prigušnik
        [109] Smanjenje šuma
        [110] Zaporni filtar
        [111] Brzina telegrafiranja
        [200] Antena
        [300] Uklanjanje impulsnih smetnji
        [301] Smanjenje šuma uključeno
        [302] Automatski zaporni filtar
        [303] Ručni zaporni filtar
        [304] Kompresor uključen
        [305] Prilagodnik antene uključen
        [306] Slušanje
        [307] Fino ugađanje prijama uključeno
        [308] Fino ugađanje predaje uključeno
        [400] Izvor kodiranja
        [401] Izvor signala za dekodiranje
        [402] Izvor postavki dekodera
        [403] Predajni D C S obrnut
        [404] Prijamni D C S obrnut
       *[other] Postavka { $selector }
        }
    .morse = POST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Zatražene postavke.
        [applied] Primijenjene postavke.
        [observed] Očitane postavke.
       *[memory] Postavke memorije.
        } { $available ->
        [0] Nije dostupno.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] ZAHT
        [applied] PRIM
        [observed] OCIT
       *[memory] MEM
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Prijamna frekvencija u hercima
        [tx_hz] Predajna frekvencija u hercima
        [mode] Način rada
        [bandwidth_hz] Propusni pojas u hercima
        [rx_vfo] Prijamni V F O
        [tx_vfo] Predajni V F O
        [split] Odvojene frekvencije uključene
        [offset_hz] Pomak u hercima
        [rit_hz] Fino ugađanje prijama u hercima
        [rit_enabled] Fino ugađanje prijama uključeno
        [xit_hz] Fino ugađanje predaje u hercima
        [xit_enabled] Fino ugađanje predaje uključeno
        [power_mw] Snaga u milivatima
        [channel] Kanal
        [encode_source] Izvor kodera
        [encode_control_source] Izvor upravljanja koderom
        [encode_enabled] Koder uključen
        [encode_ctcss_tenths_hz] Frekvencija kodiranja C T C S S u hercima
        [encode_dcs_bits] Kôd D C S za kodiranje
        [encode_inverted] Kodiranje obrnuto
        [decode_source] Izvor dekodera
        [decode_control_source] Izvor upravljanja dekoderom
        [decode_enabled] Dekoder uključen
        [decode_ctcss_tenths_hz] Frekvencija dekodiranja C T C S S u hercima
        [decode_dcs_bits] Kôd D C S za dekodiranje
        [decode_inverted] Dekodiranje obrnuto
        [tx_inhibited] Predaja blokirana
        [receive_permitted] Prijam dopušten
        [serviced_ptt] Primijenjeno stanje tipke za predaju
        [running] Pretraživanje u tijeku
        [paused] Pretraživanje pauzirano
        [list] Popis pretraživanja
        [activity_hold] Zastoj pretraživanja zbog aktivnosti
        [direction] Smjer pretraživanja
        [priority] Prioritetna memorija
        [failed_memory] Neuspjela memorijska lokacija
        [last_error] Posljednja pogreška pretraživanja
        [deadline_ms] Vrijeme do sljedeće radnje u milisekundama
        [skipped] Preskočene stavke
        [dwell_ms] Trajanje zadržavanja u milisekundama
        [resume_delay_ms] Odgoda nastavka u milisekundama
       *[memory] Trenutna memorijska lokacija
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Gornji bočni pojas
            [4] Donji bočni pojas
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P upravljačke jedinice
            [2] Vanjski izvor
            [3] Radijska postaja
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P upravljačke jedinice
            [2] Vanjski izvor
            [3] Radijska postaja
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] A M
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] nije dostupno
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memorija
       *[scans] Popis pretraživanja
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, kôd { $selector }. Čitaj { $read }, piši { $write }. { $minimum } do { $maximum } { remote-unit.tts }, { $places } decimala.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Kôd { $selector }, izbor { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Nema više { $catalog ->
        [capabilities] postavki
        [memories] memorijskih lokacija
       *[scans] popisa pretraživanja
        }.
    .morse = KRAJ { $catalog ->
        [capabilities] SET
        [memories] MEM
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Makronaredba zaustavljena
    .tts = Makronaredba zaustavljena
    .morse = MAKRO ZAUSTAVLJEN

phone-authentication =
    .text = { $state ->
        [login] Unesite broj sandučića pa pritisnite ljestve
        [password] Unesite lozinku pa pritisnite ljestve
        [authenticated] Prijava u sandučić uspjela
        [unavailable] Tražena radnja nije dostupna
        [failed] Naredba nije uspjela
       *[retry] Prijava nije uspjela. Unesite broj sandučića pa pritisnite ljestve.
        }
    .tts = { $state ->
        [login] Unesite broj svojeg sandučića pa pritisnite ljestve
        [password] Unesite pristupni kôd pa pritisnite ljestve
        [authenticated] Prijava u sandučić uspjela
        [unavailable] Tražena radnja nije dostupna
        [failed] Naredba nije uspjela
       *[retry] Prijava nije uspjela. Unesite broj sandučića pa pritisnite ljestve.
        }
    .morse = { $state ->
        [login] SANDUCIC LJESTVE
        [password] LOZINKA LJESTVE
        [authenticated] PRIJAVA OK
        [unavailable] RADNJA NIJE DOSTUPNA
        [failed] NAREDBA NIJE USPJELA
       *[retry] PRIJAVA NIJE USPJELA SANDUCIC LJESTVE
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Tražena radnja nije dostupna
        [muted] Zvuk isključen
        [unmuted] Zvuk uključen
        [failed] Naredba nije uspjela
       *[completed] Naredba izvršena
        }
    .morse = { $result ->
        [unavailable] RADNJA NIJE DOSTUPNA
        [muted] ZVUK ISKLJUCEN
        [unmuted] ZVUK UKLJUCEN
        [failed] NAREDBA NIJE USPJELA
       *[completed] NAREDBA OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Linija je zauzeta.
        [unanswered] Na poziv nitko nije odgovorio.
        [declined] Poziv je odbijen.
       *[failed] Poziv nije bilo moguće povezati.
        }
    .morse = POZIV NIJE USPIO

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Unesite broj sandučića, zatim { $terminator }.
        [pin] Unesite pristupni kôd, zatim { $terminator }. { voice-menu-back.tts }
        [retry] Prijava nije uspjela. Unesite broj sandučića pa { $terminator }.
        [menu] { $voice ->
                [shown] Poruke: 1. Ostavi poruku: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon na radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Obavijesti: 4.
               *[hidden] { "" }
            } Završite odabir tipkom { $terminator }.
        [folders] Primljeno: 1. Spremljeno: 2. { voice-menu-back.tts }
        [inbox] Reproduciraj: 1. Preskoči: 2. Spremi: 3. Izbriši: 4. { voice-menu-back.tts }
        [empty] Nema više poruka. { voice-menu-back.tts }
        [destination] Unesite broj sandučića primatelja, zatim { $terminator }. { voice-menu-back.tts }
        [record-rf] Držite tipku za predaju za snimanje. Otpustite je za kraj. { voice-menu-back.tts }
        [record-phone] Govorite nakon tona. Završite tipkom { $terminator }. { voice-menu-back.tts }
        [review] Snimka je spremna. 1 poslušaj, 2 snimi ponovno, 3 { $review_action ->
                [send] pošalji
               *[save] spremi
            }. { voice-menu-back.tts }
        [saved] Spremljeno.
        [full] Pun je prostor za poruke.
        [interval] Unesite razmak u minutama, zatim { $terminator }. { voice-menu-back.tts }
        [announcement] Nova obavijest: 0. Postojeće: 1. { voice-menu-back.tts }
       *[unavailable] Tražena radnja nije dostupna.
        }
    .morse = { $state ->
        [mailbox] Unesite broj sanducica, zatim { $terminator }.
        [pin] Unesite pristupni kod, zatim { $terminator }. { voice-menu-back.morse }
        [retry] Prijava nije uspjela. Unesite broj sanducica pa { $terminator }.
        [menu] { $voice ->
                [shown] Poruke: 1. Ostavi poruku: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Telefon na radio: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Obavijesti: 4.
               *[hidden] { "" }
            } Zavrsite odabir tipkom { $terminator }.
        [folders] Primljeno: 1. Spremljeno: 2. { voice-menu-back.morse }
        [inbox] Reproduciraj: 1. Preskoci: 2. Spremi: 3. Izbrisi: 4. { voice-menu-back.morse }
        [empty] Nema vise poruka. { voice-menu-back.morse }
        [destination] Unesite broj sanducica primatelja, zatim { $terminator }. { voice-menu-back.morse }
        [record-rf] Drzite tipku za predaju za snimanje. Otpustite je za kraj. { voice-menu-back.morse }
        [record-phone] Govorite nakon tona. Zavrsite tipkom { $terminator }. { voice-menu-back.morse }
        [review] Snimka je spremna. 1 poslusaj, 2 snimi ponovno, 3 { $review_action ->
                [send] posalji
               *[save] spremi
            }. { voice-menu-back.morse }
        [saved] Spremljeno.
        [full] Pun je prostor za poruke.
        [interval] Unesite razmak u minutama, zatim { $terminator }. { voice-menu-back.morse }
        [announcement] Nova obavijest: 0. Postojece: 1. { voice-menu-back.morse }
       *[unavailable] Trazena radnja nije dostupna.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Natrag: unesite { $back } nula, zatim { $terminator }.
    .morse = Natrag: unesite { $back } nula, zatim { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] Za { $callsign } postoji jedna nova poruka.
       *[other] Nove poruke za { $callsign }: { $count }.
        }
    .morse = { $count ->
        [one] Za { $callsign } postoji jedna nova poruka.
       *[other] Nove poruke za { $callsign }: { $count }.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Dalje: 1. Razmak: 2. Ponovno snimanje: 3. { voice-menu-back.tts }
    .morse = { $name }. Dalje: 1. Razmak: 2. Ponovno snimanje: 3. { voice-menu-back.morse }
