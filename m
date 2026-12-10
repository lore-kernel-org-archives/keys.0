Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913359;
	b=iIIScBTx4TCYocHgoc6cW04WmYhhRvKTy5cyKZMzACryzsM1oBrMK8zxcXZrAKoj0iKx
	 V0RfbYupoDkiSY24Ltp95Wqu0G9GAjXEW0eL71uQPKxh5ohyKoGJzcTiRYV8lA+JKXwSi
	 ioBg+mwMWGKBNmPlrnTm5S/3y6+8b54zCxe0OmqR7Tsh+8kebu9w/7mUOdNRS1g/un7Ix
	 NJvXacJECkaeY2n7Ot0tTJ1ka2Cee4m69SVCP7ImrKmh2pW+ZO1CECSq1xWOecAjNeerR
	 sG6D4qS6hml/nUQqpfOedOn3dA4sYrmB9pPXNnyn3uusAaV0WVy00bS3H1YzTQpDi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7voVZ6zFCxGgbhMUsDd3ZOdlULSwczVlvvNYl/GaUA0=;
	b=s4kuKWvJoi3r+fLjCSmAU4/PozeZH6hexEAmd/P357oFhqwLzn3q9DRMlVe7vFl97kCP
	 wJko7LRFAUDkn+H4JB+Sr/BWvhh5GOYWXoUYLUh/GK72SxHlUR9rjLcxl78C4maa+m7h2
	 kooxIdRb9OhydK8YVGyQjfz7MtB165tlfdNXhSj/dttlzDzmJ4g6vyyW6C1qwLvV4GZp5
	 r2eqEp3IX85dIsmRGGy36KUtz7rFYHmAXwf0HDUAdywn1rZJh2MkWQpYwCbzCC2byapuK
	 /m/YjvAq4MVqMrwlfFiq8VEC/AHgC22cgTj38ES+uqLfpkta240nvSC0xP8wg25mVsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i7KDfP4C;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B018606A6A0
	for <keys@linux.kernel.org>; Thu, 10 Dec 2026 14:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B018606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i7KDfP4C
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so8251585e9.3
        for <keys@linux.kernel.org>; Thu, 10 Dec 2026 06:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796913356; x=1797518156; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7voVZ6zFCxGgbhMUsDd3ZOdlULSwczVlvvNYl/GaUA0=;
        b=i7KDfP4CoJpFSOUeKDwq1gUMxWwAnmb8bqdzoS3nlKgApICuQAeUhjpTsWyfnaqo3o
         EXygKNiNHq5cM2pACSOd0If6d7Q5sI3S6GkzMYAYOCOHPXY/XHh/TXdnrobaR0hEfO+4
         2ecMl1X/Pdo0KgexgT7p5J0G799OGh9K23g0TJrcBier9yde8qXGztqx29RG3CprNFg9
         nytbjazgzApeAJY+Qf00eEjLoyVMnGrKm7g1YRMWDMdJRppHGBPtcwN13pHy/dmLCx38
         6juHXdh+IvUVOy/SEFhxDUzr/NJOD8qchcrC/PD48VyTIZAob6SIAe1qgKlWHvhTl7lF
         pSHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913356; x=1797518156;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7voVZ6zFCxGgbhMUsDd3ZOdlULSwczVlvvNYl/GaUA0=;
        b=nRYNZsrdjWs2/jxmBGtwcud5OyX+fAfVh823eVkDSVPfD2aLRUg1GSQho/G0RyUinr
         L9HDaidDgMb/3lkFJii8WqswPYt/k54pGhK1A2OOjVN+igfOYVdTM4M6sYm74ToHBDNE
         odv0yWELajEYgR1vd8/PIx6WZsDEnRDm2JJWPIa3w2OIU3x/kPXXEbq6hN7xklA+1iXD
         hFI3Swcnl/zCoAFuIj/eb0t5WtP8si6UStDFLSTtBykwv69240EXznCTDp0fB5utg2uO
         1z4Y33MzfJR1p1vkNLntntikMb2CS7/+Zmf+JdeOrz1ITF+86KddKEE4dDgwbfHdDvV3
         imYw==
X-Gm-Message-State: APuU4Z+T1b1xmrzuGZ+LD48bOxAwjguYgJ6c1m3Ng9fxsbbCi7jTloLi
	H73CZAeKs+XA5UudUXV7hXxV6ynW13JaYhwZuVd/xHCb0QXDo/DZJh+J6Vb9T9r4Qaw=
X-Gm-Gg: AZFdTZcRHdbhT+ajVeKp/HMI5IYNQnCIKtGCVJ0lwdCbNLZKD30omG4Ptn8vSUJpmBK
	ekUNj40gflE/B/z76bYT8bC2Nm35ebfjLCpTq3cdEkabG30SWqGPfrUqrzSw89DPRRLGWjqHW2x
	etjhaotMm7Y7l79tHgpiGlS8mcQp04QjG0t7f4sQSzLJbTz9gqPPsLRagpWvvfKqyK8DuQM5s4j
	0zPvkqpiJeadoDlhN05Wywh5iyEe//sDuDQIS4fUBrj4hBDrYiNr9ciyXi3CaHAiUg0Ad5Hrn+I
	k6hfp0YT2n7p3VsfEb1LRIqQK/TWUsFSy2Q2TRnSj3GR6EfsUnFKG1OAbaRRpVw5NKQfOG1ZIkR
	QPdwBJAdfiX0CVwqt7FA1y5HjSUmykIBLKv/Fr4kKgTBc90FPa6sPgUeBghfMBdWKKuGjdLGykA
	Cx5mOtJ/7JZt/hJ9ilfL3cvLS7SzncHQWKUt8HwFzFh8s+HFCjVQsXUe/JlNrkuHS2ExxxT4LQ0
	OvpVNBonL26jUgJgHF0IoJbiXdQxS27d1EUY5JJordDGOJRQdrDrRq4PfPT1GE5qaU3y2L1BXD7
	lj1/mlBw32ccpUwhjfR4AUDX37yr0Wp+FvhNB8dNnndcLZnzZnZjRBFSmNGIMKwxttglG+g8W4N
	xpFl9DCpUz+6CnBNh
X-Received: by 2002:a05:600c:8b10:b0:4bc:5e8:80ea with SMTP id 5b1f17b1804b1-4bc0ed192bemr118343065e9.18.1796913356475;
        Thu, 10 Dec 2026 06:35:56 -0800 (PST)
Received: from localhost (p200300f65f125a0859d0d8e191dea944.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:59d0:d8e1:91de:a944])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1b4b6d5asm84633195e9.7.2026.12.10.06.35.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:35:55 -0800 (PST)
Date: Thu, 10 Dec 2026 15:35:54 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sumit Semwal <sumit.semwal@linaro.org>
Cc: keys@linux.kernel.org
Subject: Re: key update request
Message-ID: <axq2xlm1muGO7nsY@monoceros>
References: <CAO_48GFaHhWHxovn-PrFnaJFvQ_YWTFcU8=NR2gkt_yvK36JhA@mail.gmail.com>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5po3ex25qwk47nhi"
Content-Disposition: inline
In-Reply-To: <CAO_48GFaHhWHxovn-PrFnaJFvQ_YWTFcU8=NR2gkt_yvK36JhA@mail.gmail.com>


--5po3ex25qwk47nhi
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: key update request
MIME-Version: 1.0

Hello Sumit,

On Thu, Dec 10, 2026 at 03:02:37PM +0530, Sumit Semwal wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----
>=20
> mQINBFEhAggBEAD2UxwVDqsqud2IJwRVWRgbN7+6EMSje0A7UfSW5aoZ7YyJ1wyf
> lrJ6/cPQ6btp079SNFABRRDZIBzq5Vc2HuuWdSxYp2TcxfrefIyZkIc1GpGhiXkI
> [...]
> 9gNUubuEfYEkf8IbAvr9oiU4MXrUWiWwDJ9k5OrkFAYjG2j0ANVmDliw8fuA6QsP
> JVzpQhL1m/7W/QWzEfOQdblVpS4GB7E7voJt10pV7FLkxmM=3D
> =3DbNp9
> -----END PGP PUBLIC KEY BLOCK-----

`sq cert lint` is not happy about your certificate, it says:

	Certificate 01BEFCD5AC2E7E5B contains a User ID (Sumit Semwal <sumit.semwa=
l@linaro.org>) protected by SHA-1
	Certificate 01BEFCD5AC2E7E5B, key BEF582D4ED5489F5 uses a SHA-1-protected =
binding signature.

=2E Note that compared to the current crypto drama where influential guys
cry "alert" and "danger" (preferable in all caps) if you're using
rsa2048 or ECC P-256, SHA-1 is already frowned upon since longer (just
not that loud and high-publicity).

See
https://lore.kernel.org/keys/fxotnlhsyl2frp54xtguy7ryrucuwselanazixeax3moty=
yoo3@7vf7ip6gxyvx/
for the glory details and a manual way to fix that and/or use
Konstantin's scripts in the pgpkeys repo to fix your certificate.

Best regards
Uwe

--5po3ex25qwk47nhi
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsauL8ACgkQj4D7WH0S
/k665AgAuM8bSW2bJG+ZKKuHMm+/g7ChTYn4jEy92v4Y6iepSohDKv74fIsbfvWt
BKc75t00gibXP6jjngmMT1plqq5y+sZCku/1OiLzYa/2uLrKNUQzw9rtXpz780U2
gn72IVAAfEw8ivDkzs3kNNFOKo0y8OU5paZcwr31+oVVJGlXrhtCQ1z1jFcJgugQ
WLQPXiGr1GwUQ9t+Ww/cykmHCFmyZrSfZ5mqw6WPRZAS/ISSWYvcfRCnZ+43UNCL
fBHVnCFj+ssKLArSwu4mOj71s9ErA5iTryeG/YWwugMBy4H4sfo9DbygPxj7Xy/h
vneDfkct2MlzJcfBaMGDifFL6eVcaQ==
=70fH
-----END PGP SIGNATURE-----

--5po3ex25qwk47nhi--
