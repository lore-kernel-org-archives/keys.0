Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685078;
	b=SDS8VRFWY+ajqmWcJFphyPxRD7SJMOC+Mh9bVwNzUjrFQ5PPp4gjNJZ3RpoGWBMmbiTk
	 L/bx6nrEhnxJeSb2DDL+QJBzhWJSSVeX7i0k/OLnOpkaM8mrcZyhTdbZmtLanlsq/YJbM
	 L91IrP53pT2nsQKQgxSO3Wq2cKGy8PYNirS9AnM2Vdq8NItFc49nIfGA0jPkQmE6dECwf
	 QQTjiDktqUjxiyhzJcXzS2FfLrlgRfbpzNXdfFZFOCoXPgpdDly/OFOs6tClVQud5p00/
	 pESG+cvdhndHMNEmFwSI+UBWoUqElBkB+U0ixYrozxvkbvSpOu4+7u/kPcXi5UsUaiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=84k331SAJCM0wRnKpYAzxOcb+TsicedNxidzsD8wqAk=;
	b=0K8OkiCLV0RARKVoJY3DIGwfmyeTVCInAid5oMCVZTFYbRciBNJDwpmhXFx5jCq5hwG8
	 9ZZxrFsyfjD3vvM6Qwm7ZRtrheJeUoeCEix/2CeE9jbaz7v1A7qILHdR8WH7kvdRAOCCn
	 o2jYJol/40eFk+ZzBZzPDAJ93IEm2Ux2bqMGwFq565XbUjYxwAc9ASYiMTXN5h7nJnG3Y
	 I1WcG+7nrsUoTlfRWz9mV/B4TbxtDyxxfohz2EZgGdSGoxCEAGU0IllkHsun6Bws7qDJS
	 gokB9DpbzRDGbvK4cD0FtZHb426VsjNLXVKKDVZ5a3IcJgJHMT+hJFnozHOR8sKeLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XDd9Nq1+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96FF606A332
	for <keys@linux.kernel.org>; Sat, 19 Dec 2026 12:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XDd9Nq1+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so27857345e9.1
        for <keys@linux.kernel.org>; Sat, 19 Dec 2026 04:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797685076; x=1798289876; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=84k331SAJCM0wRnKpYAzxOcb+TsicedNxidzsD8wqAk=;
        b=XDd9Nq1+wA5k0zrUYo0R1S2RVgx7DmiWrpxw0dZ1EqjbjvYJ94nSKhqKIAE388vRoY
         +hB4tlhCVpgB52tOGb74Zrdhv3LXLqip8CBIk1lbGPBUuOw+m5s7q8IZpQTyXAk5Tzwb
         RPPbkLKfOp4TQ5F8NfsmeEh2g2LrLYCUZSMMArUL8UhMcRG9GFp9VrC7fp/UybYbcZiq
         VRitzT2Wuw6TDR+TuqemjhSlNY0YQIfr45EjKRxvKejaFz0939GiOsFtuv6BFejvbUcC
         TLNYFfjYI32qCJ5z3eqo6dgNB4gPxKIhUbW/8arpGGkGv1dClblRLjLFqE9UDuz4Po0k
         NnuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797685076; x=1798289876;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=84k331SAJCM0wRnKpYAzxOcb+TsicedNxidzsD8wqAk=;
        b=mCo+AV1qrcXEvZjG4Npv+MlrdsT3SqokYoy8WvlyOveKexPlsP7KXjPozMN4gi3ytK
         F05G3z0D4XFed+y4CtmNAt1eBpp0E4U8VTE4efPAtBnN4H7Vxcm4lbiNDbyC7tukdRSt
         UjkjXGttoIzF9oF8E02W8ytMfQP1tJphmBZZdspk8JddegFGbLnhOGCeb3LoL7VRDaef
         13MR5Ayz5cqPU193wXR3OIWcS0aG4kPxhL/xJeGqZC5BD5YkGNh2CVIBN90czaikWPta
         mSOr8dqlVj46MIBsuS2CWRO5nhuw9pN7jxZRncjlVoiPfK9goMO++Nj5lLmEX301PKDC
         +P9g==
X-Gm-Message-State: AB4q+uEGaJ3rLd58mK4QD+i/LZfWziybPt162+vSDYdhoJoZ6F9i1nes
	JS3Fwq9PfTBSB7jmryGSxX7I/vqgpdrM8PzvRNrIRZ4qVTsxApBnPnHImmCY8hyBC3mYhmk7Wht
	gc+Ne9uY=
X-Gm-Gg: AZFdTZdgdQa+2EGbKaYLnz425vh8vFrkrbiHSzCvKWnyucEj6gH0qoFbExIYA7xTp9z
	i2Ci+16osRnLKs9sARSZ41wXNOTLoIv9gAm+YFAFN0/nYq0XlWIC1ML7mprVHxoYCT7i9fpiFnb
	heiNOCTYZsg2SOlnKey7Ihysvo54b1j1otxMhZsVTsSlwwJ/Hlrs/+COYAEgEidBI7/vTBv1va0
	7VvmzNq0CiCle99CYbKcc+LMxsh8cz+rKv+7r3vfdXfeoR7l0ikTc0rELBiliG5V/+drDP34bzj
	9V98Qsl2RfWiInPGoIXTT7Z3TmrinqEmb5TSVM3HRV/YvWWbg0TgOtCyMUa3i5Art5wCZsPiBel
	EkgZua0apJCgLHA6Fe6HMIJ7vmnZUiD39PC5TBqBn9XpW97n2O02dEmMDpLPW8txERN7v+UVdrw
	AbU5ogwIniVi+m4wRqx/TVCxixXa0lhS7v0o30US8iyI/mchrlALYPiCS6wNdTz7++1aHU2EmvP
	VRLGooTEAAz+vCDb0DHOHl2WlVnweYX32o96F9Fy66ZUEs2GcOG7k7Fpvch1BMy1dZ/glBIyZMX
	8ZaGCggyrOaVGoVl4g4Lk1+ETajVGCdim1Uw8DjTqeQeughRRAGBc6FD
X-Received: by 2002:a05:600c:8b66:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdb26a2097mr24837015e9.0.1797685076228;
        Sat, 19 Dec 2026 04:57:56 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm46116725e9.0.2026.12.19.04.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:57:55 -0800 (PST)
Date: Sat, 19 Dec 2026 13:57:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Weijie Yuan <wy@wyuan.org>
Cc: keys@linux.kernel.org
Subject: Re: New key from Weijie Yuan
Message-ID: <ayZ9ZsqTvGiKqV5v@monoceros>
References: <aySjdfHstQhuN7T_@wyuan.org>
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
	protocol="application/pgp-signature"; boundary="avhhki6jg2257jql"
Content-Disposition: inline
In-Reply-To: <aySjdfHstQhuN7T_@wyuan.org>


--avhhki6jg2257jql
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: New key from Weijie Yuan
MIME-Version: 1.0

Hello,

On Fri, Dec 18, 2026 at 11:07:33AM +0800, Weijie Yuan wrote:
> Here's my recently signed key. Should I better wait until
> account issued and add a uid on it?

Adding the certificate to the keyring now is fine. When you add a new
UID (be it kernel.org or a different one), just upload it to
keys.openpgp.org and/or keyserver.ubuntu.com then Konstantin's (more or
less) regular update job catches it without further human intervention.

Uploading works via:

	gpg --export 8862F04A27CD3042 | curl -T - https://keys.openpgp.org

which outputs an URL for UID verification. Once that's done updating can
be done using:

	gpg --send-key --keyserver hkps://keys.openpgp.org 8862F04A27CD3042

=2E The latter method is also the way to go for keyserver.ubuntu.com (then
obviously(?) use `--keyserver hkps://keyserver.ubuntu.com`).

> -----BEGIN PGP PUBLIC KEY BLOCK-----
>=20
> mQINBGrVyoMBEAC5tlBj5zkVvTHvwpIWelp03SDkYgftP2+bNkCtHbHH5ddzKt+C
> DwLTmbnI7Px/4BUc0RKc0OXYq5iCF70Sx6ZXT/0yxxZd7m29O7HrWRVSAcl3qmTz
> Oxs8QhGyA6PfuWWhtPbz9K9MKcQgJSpYePSduH7W0pa66N+weOzoUQp6Bzp3KCsr
> [...]
> 4IE4e/Zwr4GPPD62KYh55t1aCZzhIe8VLCtfK8fpuruTtD7EkOSarOerYHBVMo/d
> SkfJ1yDTbFHCTT0ruqDaM1q95pyHNqf1zOGkEVk0NL2AU+4WnSa4MDOY0BN8KHsi
> Wcfa3Z+rbsnokeqqenoeuSOQvsMGG0FiTt9mQxrlNFTmZR1MTh6IFV6s5LL1LqXC
> 6pOZjoonGsfUmyLfBum+xOH+
> =3D4ZwC
> -----END PGP PUBLIC KEY BLOCK-----

The certificate looks fine, rsa4k with EdDSA/ECDH (256bit) subkeys,
UID is signed by Guo Ren <guoren@kernel.org> and Barry Song
<Baohua.Song@csr.com>, giving you depth 3 from gregkh.

Best regards
Uwe

--avhhki6jg2257jql
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmf04ACgkQj4D7WH0S
/k6/dQf+L0SkWqlCpPUWgjSkULK9JKYNZ/rFb6drOjZLKX0ed+TfnUZv0DjU1Ve8
+rMFpiqDMfSFLIfRwd/e7Qiz4zlRL6NTlCmG4WjOPYhpl4eGZOFThqC+Fccvfyr+
0GD41IY0a6K5oSRuZS8YIKc849OpM5OggoTmjC0m8GSaghiHL2oACrk/F/v4bN6i
/mkEAgwa6/mPTBfXl7AhYhqWWawUbsxwM9OWDPb60ElXw4clvFliO+y+RMU07YuO
TKQoPaTxjoSmiA3e0m8nNtJSdfQb3Y4fUBrlVI2GS8gEYj7haxO3Yx26aTPVQ5da
4vIjIWtY3jKJEXuX3HJpVUd7VpJnmA==
=5hH5
-----END PGP SIGNATURE-----

--avhhki6jg2257jql--
