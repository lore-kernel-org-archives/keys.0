Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795604473;
	b=FTSBJ474UO9DuF7KZzES6fsLZYYSY0NL+ndRLjVGDFJRiBSldaAxzrWnD+yBjQCsob7d
	 vE2J1pCbIMFSTeBJ/jd6hIBlxXkoiDS4A515ofn8b3nIF4AzNKequRV1BZzOPBdnQM2/j
	 e4O8a1fBkk+9gKJgh6lyi5p3OpbUc1DthnIso5m245Eg+ftHg/eVmPv7yZ7arXz6gi6tm
	 U1o2SacpirFmbAP0c8dVYz/VKldFCwjXDPjZ7pDArbFmTIs2kKadli+JezMZHwXki3nbQ
	 ZMgk1p+Zdb239CfxLCyJ83GHT48n/FybPqqX076G+JYg2Iypa41UOq9uiowgVB3aeaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795604473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qp7zH8k8lmyjSFuvGzMBH6RecIOHvhDWllVGxxovN6k=;
	b=bsp6WDe8PVIL1d5d4Oj33mSuP7rG/XXvo9bZez8HPaW5NlESvODTAl3IKPKin6GmcjXq
	 i1oppTsOIVy6GHziMnq2Ea3vO104WqXhB75Y5Ttkf9T77z3EjTg/kcuFX3TMptM8alxtL
	 RLCg2HYhiGvoe/Gf9yzEgfTe80SMOsHLxz8A5mcQ16f3n69PMnrSEuhaIIm0hlbZNTlyR
	 cmhEuXx3zE6+KtDwWlv3iu24TL1aARPvjadeecYhuJfFbEij5n0ktLRmityG+UgOdFL5O
	 qa24mSkFVw1WpNv1HoOaT2X/eFnSD3ojZ90quyM8t6HXBTbNHJZVJz17a9+hBbU6scA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rubky3RB;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F22606A31E
	for <keys@linux.kernel.org>; Wed, 25 Nov 2026 11:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F22606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rubky3RB
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso4802641f8f.3
        for <keys@linux.kernel.org>; Wed, 25 Nov 2026 03:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1795604471; x=1796209271; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp7zH8k8lmyjSFuvGzMBH6RecIOHvhDWllVGxxovN6k=;
        b=Rubky3RBG5wrCOcvbs4to8f60IBcE5EVbcdQnrMYBmsf6cCPkiYhkx1bDXT5RghxQe
         H/qpUAW3t29Oa6/nsTsUiIEm1E0xA/6dea1vaT1djWZ1PVfPYRrH0J68BGYdPa1s5L7M
         D4wcihHyDa2p7jRQTdjN1IRPXsFnyFomiGWaGO3qtEJP3+WdZzSraxRdPRNJ3kX72xKv
         GiDz5QsMBcO/Ya7dT2y3A0q8TdBU8U/v/DZCCWamHMlMiCSWdrkOLMP3tkF8i6rrvuxr
         IeB8yxUCdDCrU6mS3Kl3XQz5ksHt2EwHhIsSvhRHKCaCJyW8lFhd9g+AxyApvSLyrhmX
         Gwvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795604471; x=1796209271;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp7zH8k8lmyjSFuvGzMBH6RecIOHvhDWllVGxxovN6k=;
        b=Qj6/+91n3GlqR86WB1D4TYOJpg2FrvANTObFANrMsAD3n+2ZkMSLK7FNbgn0K381d8
         BNRY9nC852TT2KOFHpUdOZ8YBl2nqkkKE4frxAep1DnXjbrwuMn+mW7ElTAG0CKzjd71
         IJGOGBgUijvsiGm52Wyfk9tAVqS6mqe1C551J1tweMX1NL4JsFiAeSrSbSPlj09EfL1P
         46CI++oKtvqltVsyN+nS8WAzbaw8yv+JWhozhkT3ZOaD6FYdE4R2Z3c3Exw8jSK5wDua
         JJunAM37nDw9rjkJh6BD2xlITR62VbqmT2ucI+sUYjcNq38gkfRhAC4XgXCk6aXOBZjl
         /IBg==
X-Gm-Message-State: APuU4Z/PXDXyTqB7nNlpTaZcJPBMWXqVhfYYWeErm4LsJ6S2AT33LOwu
	n9B1j30TqIpEsBytTwz0aO+X8BAXhDgAQrUsu6Puu+nEg8+WUeKBAAp6AMibM/V38vI=
X-Gm-Gg: AZFdTZc12/4lTYKooLoYpEraRSoO0pshl09nfOpa7Ale8gm5VrUC7x9wvUP47swF16i
	t9sWFWzDQTKSQ3SeaFscUgYXWhw0Ntl9ZkpZkh1LbegavhZbxRJxW/P3ACYZPxzZFLsf6WPc/VU
	/OohDhfhoIrHEWSOnxhksAECMymDZKqUf0ZCvoWHqkBOn7iOrupGGXGOa5ZzLtObenFD8POmXIE
	dEZ/WgOoo19oKEhs6Bc1O4so72xd6m2mrGP2bjZaFnXeliXAbUNOZJxaX7PWLryCCh4lAa9b8lj
	MTF4dWzTNQrLgr9zDD1H/7yLf8xxi+gBLW+dB+0mYTq7KwSMowWnVaVv05IaMORWGK6cbujsKwG
	UqfAarj6SDuJs6QK+zTBdcI1PfyyQVhXd5HfDYDzqhrI7TIVH5PNVPtr+jhN0MDYoY1XqRz++J3
	8Zmy+GW2UIfQm5p6nHA2hJAg7rKswD6unQXIuj/1T57niSiV7PYmCB1hJO8WW7v7ccEFGFsmRay
	RqEkAA3lZMjgPIToteh6jlzp+LGIuW/Y3Yc715OFI2+plowkur3z15IQW6a03CUXbZBS0ftyE42
	ph1b7mfke2n2T3OrxecTVSdrQO6MfhIKBwnmW7REVQMnirtAv24I0gAYFqbu4mNdnOgnkqDVRGJ
	PgYKoNTGBT13RYrhA
X-Received: by 2002:a05:6000:4b17:b0:48e:f47:273c with SMTP id ffacd0b85a97d-4abaac57a40mr33589951f8f.8.1795604464943;
        Wed, 25 Nov 2026 03:01:04 -0800 (PST)
Received: from localhost (p200300f65f19a9043ef7230869dfba63.dip0.t-ipconnect.de. [2003:f6:5f19:a904:3ef7:2308:69df:ba63])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6a67fe48sm30769958f8f.23.2026.11.25.03.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Nov 2026 03:01:02 -0800 (PST)
Date: Wed, 25 Nov 2026 12:01:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: keys@linux.kernel.org, khilman@baylibre.com
Subject: Re: resigned keys from 5937189AD3FBC665
Message-ID: <awa-1aMYwCKjIVLF@monoceros>
References: <8aa047e28af3c8d18f3d324cceccdee1@baylibre.com>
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
	protocol="application/pgp-signature"; boundary="ysm6m3rlwksobjrt"
Content-Disposition: inline
In-Reply-To: <8aa047e28af3c8d18f3d324cceccdee1@baylibre.com>


--ysm6m3rlwksobjrt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: resigned keys from 5937189AD3FBC665
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 12:19:57PM -0800, khilman@baylibre.com wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----
>=20
> mQINBE6LPQUBEADlQn5iVghJdBMdwhE74rHRHlErZLJ33Kl8ON3D8aErN/nD27K/
> pOuXsepPo1nzgBYSZdGBktCGf62MKbJ9ksXF6M6ZrUd5S1yKypx21sHk+zzOGjN0
> dKbcEZU3d/A8RrDnJjrvkHUHnPOSZfz65wcyc3AGPjsn11fECspMtpoEevM/tMwg
> [...]
> fF0hS5GzT6dYtj0Ci7+8LUsB2VoayhNXMnaBfh+QpAhaFfRZWTjUFIV4MpDdFDam
> e7PB50s73gF/pfQbjw5Wxtes/0FnqydfId95s+eej+17ldGplMv1ok7K0H/WJSdr
> 7UwDAHEYU++p4RRTJP6DHWXcByVlpNQ4SSAiivmWiwOt490+AQ=3D=3D
> =3DTcfS
> -----END PGP PUBLIC KEY BLOCK-----

That key block was imported into the pgpkeys repo with commit
4a0350f67e785c72894ebe7563591239fd4be74f. Looking at that it also adds
various signatures by folks !=3D Kevin. Is that expected? Being pretty
sure that Kevin used scripts/resign-modern-hash.py, I wonder if that
should better reduce the exported changes to not add burden to the
reviewability of these changes (that are already hard to inspect
anyhow).

Best regards
Uwe

--ysm6m3rlwksobjrt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsGv+cACgkQj4D7WH0S
/k6o1Qf/bIvl6LsOndf1Ri1mF+zKW63aJhEbM2FU6GssMkezWHg7esvHWqMkhMo8
7Wp2GRycgx0CAUTBrho5EqhDvwexks2lSQvu+5FPHOySLcFiMI1cn6u/G6ExNP1C
pM/40C5sQr1Kxpu7kaqp4EaOVAed1jAPRxdikHFHy+6W6CDGCILNvLOsHq8CDdw1
7S1cgyiYx5xs0/gZgGvNqdSCCUyBBHawdlZ0hGhOutzmyTsMg1K3v1BmTP8nCWOo
OijAGlogNyfewfKZ53bZacnJJMo4NwTV/Eu6Be75mHF3zEYGdYhtXpYts0UCAG09
0Y5BX0+TCUTMZG3EJ7MD0e327A24ng==
=j9bg
-----END PGP SIGNATURE-----

--ysm6m3rlwksobjrt--
