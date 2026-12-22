Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970074;
	b=OEZRC8I/jT0AvaNCtLZTgaJi6OfwrnLOfkKv84KMdPKx83oXkvEFo93+XGRooCjRj42W
	 7/MdM5YTIJl76pgIH+n8zl7/vM7usKu7f+P9d93ovwb3weJFOU23gmQD09Xv1wWbiLu34
	 x+hAFWQLaTC8t6CKjpiyJEmuEvXmfkwpfOEFEbMFGdAXfdyplmlfwWLlgK9Ksbza67ajO
	 ru57lqEBZdZY0Hndqx0NV5fAarAfhT/BQOzqY3Cr8lQDcrap8fX3q1dg7J5urLPOlmvF/
	 sizIujLC5PSTCxSSmWAzcal2IooozzdwavRLONcQArX0dzbpPXWIcPDTAnN10GcSw9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970074;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QwBcGpVFbnTvvm7SM28oDxvrVXTi0/GxVOiW9qgHRlI=;
	b=lj+GUnj4ZnnXPDDOBXrDXe6x+Noevq5t1i4pNEbGIYsNRZiDITqfquSbJS0R5+t8ImOK
	 s7OEJcIOmhuNDVJh9oztQhCGCgYLLEc2eu1PVg0TZySMjnEqKC8K80guUBb09RavtrJPy
	 BeqgugOQa4vrj6jpDBpFGazb726SHu6P9UsZB5OGjThYvHm5txmOXDKioQy2k5aFVtSeE
	 8WpCc6CZT6cjFaGP3moL0wbRCVJ64Q3a0gqV7G5dPaid+XZ7dJUsVytNhWgXMyANGeSK8
	 CxsfQZbWmZe/DyiwkLIjwkyaIyTIsswQPlPtyrvcqIuYmfOpbQctMCbUfpS3HfhGkEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nLqLS4A+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03991606A31A
	for <keys@linux.kernel.org>; Tue, 22 Dec 2026 20:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nLqLS4A+
Received: by smtp.kernel.org (Postfix)
	id E9FBF1F000D9; Tue, 22 Dec 2026 20:07:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797970073;
	b=cdgivaE4tC1Y4DYatvzhHSoyva2QLElELtyFK6mQcTjJRf17BsFvGgjOrmfT1BPcn2NZ
	 DwkEvIeNXvxevixeLDRgOApd77GDHcq4XKqpcrIAeQe1paVCre1XZipavgEc4SahPhq9v
	 lTk1umkwr7S2zplrkGuWA3uik84hKA6eRDBFty+8TNLMWKasEGJdVhOQBYx1Dh/I6y+o7
	 ECsRYR0YmERgnzWIZvcavr12FtleBkjUXeNUX5j43vYZwR9Iss6NxHD2+lpzAcauPx5+x
	 ulo/KcyCyevEFT1dN0NhqogVpkakfxHKx6EQxZEWDmIr3xkzgTa6I+2wSPMB39gOtwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797970073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QwBcGpVFbnTvvm7SM28oDxvrVXTi0/GxVOiW9qgHRlI=;
	b=BKX+gnWioB8jWXz4D9Nek6vv4unRnY1/vdeuiuOhp7bHcgCL8+d1n/uokaIvMuK59POF
	 JiuDCZ9T4pvu7UBgmnM4xplaakvZQ1LnTPUlvCOPfGHWzjv5vrZS379sQHSwt85JT/RsJ
	 T7jZqJIEvgR0N9CtWkji35MVFy9pWpGUrSUf4sj/GhPHwrXCwrQjVY0sOatd1nrtAvDaN
	 MoIvgiQnoSBLg1lDsPdzI2vsFGWm/UYqG2VjmJZJsJjk+cnhnFBCJQa5PIjz0of20S360
	 Pt4I9E5Nm0ph0a0KRIa9uPZ6OS7gDN0Afaq5mqlzbe3aoTvqS86OzN5aPKb9urv/4fQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nLqLS4A+;
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F8401F000DA
	for <keys@kernel.org>; Tue, 22 Dec 2026 20:07:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nLqLS4A+
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 4F8401F000DA
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efdb556955so600980f8f.3
        for <keys@kernel.org>; Tue, 22 Dec 2026 12:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970072; x=1798574872; darn=kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QwBcGpVFbnTvvm7SM28oDxvrVXTi0/GxVOiW9qgHRlI=;
        b=nLqLS4A+tLKHtB8a9RVXFX2u0K1HmikfLBnJ1TQ6ZmyR5Un7banMnClX+qGvNh+qBT
         y+yKDKI+B7idd7smjljLguEl3xrY30LsZAP+zrhxGh3NQOpzxozPeBnLWiX/7Hk+LgI+
         uV8kVjvoVpr3B5NmwN6E5GvFcW8/LfRXrvOs8oNrMTIWLGXu6nqQKZ3TIeRo1piTElMQ
         YuCUw/E7GqhNa0yG20LDj0IwpRqZ8K4vmot9TUd0EgLv6JHScacRCiKP7srDihROaPEx
         6c82CerhhgWS1nrUv9yAfCmwW9LF1ZBe9K9wR88N2MxtSTUZqXdxzuTKVnnOA7OvZU37
         wnbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970072; x=1798574872;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwBcGpVFbnTvvm7SM28oDxvrVXTi0/GxVOiW9qgHRlI=;
        b=miTYYGLfO2g+TK3EZHxPXOn3nepayOr6QLKM6Zo4YQ0hCb4bnE+NOD0jDH3iMQ5NvR
         sFVtHt8FNTIzeknGnOv13TJgOAv+Yd40Wj8TWm9Jtrd54YYE/y9QkXCMKgOjeuN7AW7Y
         w1LrvdcZpdfvuiVxTpNou9vfSeZczhTr1ye/rkKHrcPPRNMFT1cCacTqDYRRhrZZ/qaq
         qvJkYM2uyQMRVxmXlBTsFUR2okP2TafBNGDBr4vI0zKiNCkAgJXiWeFeTflSMyuSkvyB
         6Wz91HWN4MO+1Tf4n/L+/qnGcsmyz6r3h293XFQkQ0xUsp3g2SLK4Sn8efTUGRiuW2w5
         q2CA==
X-Forwarded-Encrypted: i=1; AL+hErE8A4tNlRyDbxYD7lnTTkIsDn4SZSInkc1rhvGvdDUiaCF4H3A81c7FMw4rTTbeLhtqu87o@kernel.org
X-Gm-Message-State: AB4q+uHX1fyfeNnx94ZRCNRPrfr3Ds3G+3PTfqY1xSC2B9b3bRt/oAnu
	Do8SUqLJRll3G7CjLGHcRA64NaJANUVvdX/f4Mee+yowYnsTXHOHS3zc/1Gi14D9S5A=
X-Gm-Gg: AZFdTZfDggXMhwO+9SEsa/Iex2b8Odc9zteTjIQeQi1RjuY0lJIWiag9DuAFNQX4a/S
	MhYRWfOVkVj8W/HlQB5L1yyJ+zZ9I27vvAXvPSonTObVChAfasPeD2jJ2xkfRgcq2yRWzWQm9+h
	lsZxYPvmn7Bmi5oPY1q6Fa04MseuHNSGvGJvjABRxN9q4WxFpoIUKYkKGaQJzdmMbJ8WtGuHExl
	spt6ird330Xr8ZLnnxtO9YFfLU27W/aF1DCofW1C5g7W55LH3QM/9fM3XWmaObbOs21aDrS93+q
	4cswWT6Zp2VOFZ6fmuazg6xXuOK4o0qthQ/LBS/c78N/F1gZWXB0xsm6STn4Pk+N12h37ve39qN
	yGC64mbl2Rg/I4urWbjoHKwZl1IdHKdYROfxvC7qck3RiYhuPZTYlRJ4ICLIwNjCR0qyLcvhaZ/
	BHyJGAzdYfbmzK7Tj1M1gwkTR6oiujuRoMFJTSaMXWjLy8d5OT72UTNTTGCG6DFlAqs8j6jazGo
	RVX5Sgq/uRckub7FAP7gYOr+Qa3Ma6WahePuStmBBsgE5OCEcjwz5WbkkCMqoDTsoNVQZ4kxKVR
	t4dB1X9jesUnqUuVdMnU+/Hns61c60RLTIwrxYOe3b3pAWgedSSigUz+
X-Received: by 2002:a05:6000:310e:b0:4f1:3b6a:7e49 with SMTP id ffacd0b85a97d-4f13b6a7f2dmr3192226f8f.1.1797970071739;
        Tue, 22 Dec 2026 12:07:51 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18737927f8f.27.2026.12.22.12.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:07:50 -0800 (PST)
Date: Tue, 22 Dec 2026 21:07:49 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greentime Hu <green.hu@gmail.com>
Cc: Konstantin Ryabitsev <mricon@kernel.org>, keys@kernel.org
Subject: Re: Update key for Greentime
Message-ID: <ayrYWDXWwgRNGh6w@monoceros>
References: <CAEbi=3dzixazPKUMWbwuPtSAixFkO+ZObS+g5G5ijiUjR0Gcgg@mail.gmail.com>
 <20261218-steadfast-alchemical-eel-9fa2de@toolbx>
 <CAEbi=3f9Q7mR7RYPbcU6HJfq7axs2ZawcwvygFCDEv79XMhpvA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="ggziw7fzthwoskca"
Content-Disposition: inline
In-Reply-To: <CAEbi=3f9Q7mR7RYPbcU6HJfq7axs2ZawcwvygFCDEv79XMhpvA@mail.gmail.com>


--ggziw7fzthwoskca
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: Update key for Greentime
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 09:43:14PM +0800, Greentime Hu wrote:
> Hope it is working this time.

Looks good to me. The bindings are SHA512 now. Thanks for going through
this.

Best regards
Uwe

--ggziw7fzthwoskca
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq2JIACgkQj4D7WH0S
/k5A3AgAiHTn6c6zgvSPPlBaIu8/YIOZ8H9uFuBaEIuY3oEJgUggOFYtEUXFvIUB
bngoJowXqXVCNAprqJbaEoxtYNAyWFydYaZHeFRTsZpFm7dl2Nh2GGuET6+3spUq
DlYpud38gmumd07c1Xt5yGUN45C5M463bcdIX4O5+m7pxS1ttmIyQcprDu3dCh8O
X40/4vrTABplqLGDJWM1HBVgW9lacU47uryfFClJlBikdd19zHpdqPgH0nWbnyxT
cy025DvCFsJq/X4yRyEAiOcU2ytGOpZv9C7hgARaLrXnrxMyX3sjXxXzq8hVHyxG
DXuVkKT0yqJd0WyRlaD7GASQ++zvjw==
=mIRK
-----END PGP SIGNATURE-----

--ggziw7fzthwoskca--
