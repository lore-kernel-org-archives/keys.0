Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684444;
	b=oz9q9t5lwgNykDTNgv2XArqDWHy5eg6JpyoTWejpfj0Sa+fbZY+Y0lkfNgqUfQrCY75v
	 p9LUYEO7LINQdYxQlSLSBEw8uXOxchCOULjt4lJFKMDyG0RBSOofl7Im8QmZyHCVtnFGU
	 aASA3E55HiYyw1hcgjBCdXv3vE8GY7/cQCQs1GTUthc+2z2P1y2CT0+BrIpeDVt614Id1
	 w0kBNvVCW8GYQxzxDSYub7nCMGpGnsVNIxtXgddKtEq00SHRqfmtFvSBX3Z9+6CyGfZAq
	 Bvi3UWRAd1R3d1Z9tNBgoPHTrybw00r0VFEuT3LiL4Hz4BufFlSu/LE9eTEssZOB1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a4R8R6ey9rkTTah6NkbUo0FBFnMpZnMu4RAA5Pa7wI8=;
	b=IFtfR0ax587m0Cxy7N2by+yYOJHZmvC8mTTLJXtP12P1WP8bAomCK/FCJq+6rqAbcSPv
	 cKAcJtoTOEoilsaFDMHl688pc/OUUvj4Uc2a5fojMAMpcaayL+bNMcK3umL2k49Kl0WHF
	 hbaFNUPUckAwgwQ6W2OrOtk1RnhwNEFw4mv2jEFm8frr1fFFD/FYTLv2tTsV5aNF9RbwF
	 ZIada1zQebYxECBQHDvFY3V8z9tQwlbQn3c91JzbNugedrkFZ9lCWzCIqF684xuldA3YC
	 u9klnpJuPyXmwqCTXqlmKBZBrQbLradqf7dArhhltms42wQB4EGRat1/47+CsRQF9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PnzleNrO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0B2606A32F
	for <keys@linux.kernel.org>; Sat, 19 Dec 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PnzleNrO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso1689955e9.3
        for <keys@linux.kernel.org>; Sat, 19 Dec 2026 04:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797684442; x=1798289242; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a4R8R6ey9rkTTah6NkbUo0FBFnMpZnMu4RAA5Pa7wI8=;
        b=PnzleNrOHADz+9yeAhpXWQgLX+bcUBz6UJz4y0/ITZpn5y5YGIZBNIZjcUsvS4BfHz
         +F0+zRIxq+DNpD14IxMN3iF3VXVZNFA8CdoewD7JLeaPM/OetrKvI3AgtIGT2IOipMLS
         rYx8+VpLqxe4dAOUMCRKCPGCnV6vTpOY2qe/QqA8C83QLAk2WejZa8xqMzYdZPzL0snA
         5iPZEb5KMUsOwL0mZEtle7FbLNyt1ijd+TVbi4TaNm0+lR6e5skDQ3NlW9aPXlfXwl1A
         iDQUbpa4/9+NJfMSSyBuC2YwGFuy3wwPC5XfryJ+2XgL0tasGKRpAdt29+/rEZiMoCdt
         YiuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797684442; x=1798289242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a4R8R6ey9rkTTah6NkbUo0FBFnMpZnMu4RAA5Pa7wI8=;
        b=sI346ZaoH8v4AuPLqUbYfvlF9ZhefCyDzHp7DReVyCq3cb4dAnPuzUhhcn1e+xkgcp
         8Q77SckWzLGHfwkhVD8UatFmyU1jpfkXdP5z2/YSJuVoMlvBJfwq3AM4vF3rNAjChz+V
         SCqFPjJXx9yjIwilgIcahM/ex1IPnubEzwg2TAF12EvbmBx+6dUoy2UUnB1aLbSs3wtn
         CPzuRtYFiOTmkMlqCz3yaUKngKOusQGQNBg93zug36UmkdNP+Em3RIAm1VAQeOUdRJOc
         WOdpYpIiVwucyOb3esPDq+F42PI1y5NSSv9UUfVpYl8XIJjOsb3gMBs0f08t7qiMSaXa
         AiIw==
X-Gm-Message-State: AB4q+uGWT+i4vR4ru5hTeB2sKRnvB5iWuQsGTYpeOlXrF4nXFG8ShC9s
	RJEE9wqAq+uCssEExsm4H2ZbU/f41lOzQW1dv7Sw0l+6zMG7dVvYAa/R9IhOAAvpAIsVXbirVeA
	4AJ60GIE=
X-Gm-Gg: AZFdTZcIalyCNC1hcOoz6ShdAZwc8siHNHzm/zfcZ5+GoT5lPvKwvW6DQ2tsm3JyYqp
	/cKfwjj6X1+RglnyCuKX2FfIRyY09fQZcHXUMzLdM2Z3CSOaLC3H2/09mTepf1zmJVNL0feinbL
	0/xRkEWjfZXA+QkF9qvDs2dQQvZZPgVeJuKcFMe5LaWcWR3cuSsru3BCrgy5+AlsXJ8QjsyHNV/
	Q5y1cIpkWotMNTNYd2CZlWVxXNRHxJdli0jnXmu2IDQDlWMgksSIAxUmOVsTN4FJt/U/w9iZ1Rm
	3jqGmqyRIGM77ePXkQijCXyN3NgY8ZnwljhZTFeqS80uoqDiW/UByZ1glhpal1h2e08LXKRGSmJ
	fEdqzb0OMq2COmzRq2gOfQDq5BZ9/677JKZJvZGWYQpMPXjSePvbECBTZ2se0nHotdzduGkRJ00
	v4vYRcIJP105/N+Ow01IH2iPNTi2Qy8qYy0OGMOafH3xx8EdJ/UgngqwRK5oxE7GJIg38EXB3Bl
	Mbo3hYtN7mkUILmcBi5TMmPqxToNyfOJbqOrRr0xwQE3yh5ruj0E+AadeN0f4yojlGnaUcPj83O
	sCA6nqWdApnSNbINPfPyNG4zYLjhAHqheKQj6ZyoPBMMpjdVkg1KbZM=
X-Received: by 2002:a05:600c:8b86:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bdb2556b21mr25311075e9.12.1797684441766;
        Sat, 19 Dec 2026 04:47:21 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4676bd7sm13556595e9.4.2026.12.19.04.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:47:20 -0800 (PST)
Date: Sat, 19 Dec 2026 13:47:18 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: keys@linux.kernel.org
Subject: Re: Paul E. McKenney <paulmck@kernel.org>
Message-ID: <ayZ8a40cEfts8xLU@monoceros>
References: <84c3302e-10d2-498a-8925-6baf0e6b9dfd@paulmck-laptop>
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
	protocol="application/pgp-signature"; boundary="i6fqio543ln5r2yx"
Content-Disposition: inline
In-Reply-To: <84c3302e-10d2-498a-8925-6baf0e6b9dfd@paulmck-laptop>


--i6fqio543ln5r2yx
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: Paul E. McKenney <paulmck@kernel.org>
MIME-Version: 1.0

Hello,

On Fri, Dec 18, 2026 at 04:06:17PM -0800, Paul E. McKenney wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----
>=20
> mQINBE6MgUoBEACglRBHAqk9CBKc10C0KUhRte+TE/CN9m8MoXUOuDf5VpTglSxv
> DbFSMXZf/CevwwHMMqccPX/VpzrE1HO1HNDcvWuiTZA/L+FvY01vNt+RTrRaDX5x
> [...]
> 1wL2v1Pg+ifIeQdJYG/c8me/NWi81CI+kJ6JRWPNt92aQ0dH7Ur2lEqdjYd0Bu/k
> lzlkXJBq4yGWoZneYW/xv/WiThDbpCM5uLvosNbqYfgEx7e6g6IJtHHnMM24ZU0H
> RyJhVSF6f94tcXOw9vPjO0Jt62ZYoadM5zgCw1xuJrnA3f4AGvM=3D
> =3DpH0V
> -----END PGP PUBLIC KEY BLOCK-----

importing brings three new UIDs and new bindings for the existing
subkeys and UIDs using SHA512 instead of SHA1. That's great!

Best regards
Uwe

--i6fqio543ln5r2yx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmfNQACgkQj4D7WH0S
/k4j0wf/fbAuDdcsIYDzr199INnWfdFjccGxtJjdr+ySOXVDpjjwZsQQOg6GrgWn
rivrAOFh+lvBfbbDRhCDNApCoLJ3DSROTrlSE8qbc8q+KNlJSnQCY68fQrAu/B4h
VhK0CM6Ca7e/3vVL1CjrP+v3uGsYoj/lMIRG/8uxtCkv+XIWIZiH2t3grmjLKWT7
ye3Nm58SercYJDUTMSIEhp/hj8WJJtUj6M9IuTs9dncYod7e0Fx5I4dLi0nfhiSq
MjcOWH/01aJVVxeDucHILkpj9S0z+vY2HOOi3hr0gqKGikGB5eStQICDy2H792zO
RRs/0/seZum8R/7prQMSQnINEkzE3g==
=UUdr
-----END PGP SIGNATURE-----

--i6fqio543ln5r2yx--
