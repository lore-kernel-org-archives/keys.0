Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925127;
	b=sjLB2/xdOvCQn93MgB7aPkLnoPutrvYodUeXNDx+CUbIFj386Jvi/gvRdsf6AKEPXNCJ
	 YCxkkWy+Cc+JXemO40Fkd2Dxy4Yg+StIpR0PbOSV6JwGQCKepbdnCIh/fIQO3Aeix7q92
	 aX5cXipkmjcFUeKNORoYfvGwuYteNd/aoqSrS4vULVSQ/3DelD9Ha7cXrhNrLrqL+am/E
	 fdBD20psUvlul8cMJQx3/6otnr3bGlsF+VcHl16lWttIBV9dHZcW7ER4JTFpK6k8ZA42o
	 BM+j+eU3Nt7xTBS03/GPh74EEzfy3vm1+1ej5A3TMIhblaytrpiGInv63Pho4N8w75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=P7V24fBboJ8r093fqo1TUL1FFVTyu8V+DHfi/jIN+FE=;
	b=vLLhmCskhd0/Dr/FBHKhuf66axmtFNR+UKzFDpmy4VIt0C19KWU2u56EisBnDErUBxKx
	 kBn50oMlSYAZ3iFiHUPNPPr3gCZbXJP40g+AMBg1bpMCzMo+CjSkAb8kLp1/iwJYHQ07/
	 QqjpZmGpTbRDS/Ns1AtH5KtMkGfMXWhyAJH7xMqPtvA1SzHPE4AMUaj+z7GqublLOBoKV
	 IbqYWimGmwyOpsPygGR0QY3nFgIIsHZWsWZo8LnVoOfRQMYE/9Ew4UY4x2xHPLhsPrEAr
	 cFmQNWz01Zyfd7e98OVfVO00WgheERefCs9zQsoZ2Cows/jUfbymtb2+XSS0Qh1SErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YN1mD7ty;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0BC606A329
	for <keys@linux.kernel.org>; Thu, 10 Dec 2026 17:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YN1mD7ty
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a358881793so27827f8f.0
        for <keys@linux.kernel.org>; Thu, 10 Dec 2026 09:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796925125; x=1797529925; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P7V24fBboJ8r093fqo1TUL1FFVTyu8V+DHfi/jIN+FE=;
        b=YN1mD7tyCe1Lj6/1mwlLLM6oWjZqfLrswDzxtmPwLvuocf3IlJOU87VXng286RiNGD
         Sf+eW6CG0ou56FszE+riD6+/vGrpD5sfZ2au8yO575nSktBAhOJaQKt3RXz4KXiYTp1+
         mMFpzlx7VwVcuqKJwJ88pti5DOriGD1mszJhW6+o8DqrbpK3yR1euoQQXIrUPW7dvuWN
         I/udo1805EIUVMjXuCYB2UPS9itA1hIefEU04nti6cLfORHcgpBf1h7YiuzVtachgIqd
         bkDLAA5Sm2yRu5LH+np+WI+ob4E91cs2/RSWno3NGQjxCj8KvvgXuqUy2gHF8Y8BoIN9
         +t8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925125; x=1797529925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7V24fBboJ8r093fqo1TUL1FFVTyu8V+DHfi/jIN+FE=;
        b=vo+Y5wqCIAR/dfcR3fooE6AMJntzxotl9sV0qp/qNngF4kPL7g2zPN6ocb2WCBLOnT
         2JmSWZsYk6z8MafQvlpU81LqH8e7B3p5oLufsOJjEFqec4+qj92u0+O8airuKdJeFRzo
         pMP0wtLSgot21q0J8KtO21qVVptcjYs2yWmQ4lX5tYH5ZqcOoPIzhhCDBQiRWgYwCDGr
         WqskmKe56TD5J1Go2NDr1sbPf1NB0Z7gJwGskrw0R91ugCuKXMrRfkNJ4Wofr87APFqj
         0PS+Spwo+GaRLwX3rShdHnI8cqIw59YhMrTUd61A1ISZxNSnWptVk5AxAjKIYY9ZQwDV
         hyVg==
X-Gm-Message-State: AB4q+uEps4NUY9Y9KHpJKgJ25CmtfiqnUX8DU7f3adjmEdUZT07+qhaS
	GpLeZhBgYOMjSIiYtU0zcu2XTNCdgaSzjyB2QfO7LLJJqsib7Eozrhnqjnb/9JmJnaRwVyMO/eV
	vJTy5uwc=
X-Gm-Gg: AZFdTZf4Y080nXnzdRLmu+KdknNLyhu+EVpVWI8UbdAtKYxX8d+yYDT75LMXlx8YMtn
	9fD2Shdv4ld8vJy3wWVLFoRCrGEVuCfhhKp1ZIYWWYCiuDdAfGCGnsOTWJLQrp5X+Og+7iQBXpy
	eXAfvQfyvxJhVzqBuZ31YKdi6xbxmVRi2lxiicVjLB7qjeL+mZiv0pLO1qJ9lKuB880ZME+bIWn
	DPif4vINC2vnWHAgUMlHKETmw/mRz7dY0xz0G4v6sgsbVzWEy6o8UnN4JeslSAGPuDafMVF4ocI
	kOm1gsOmvT7iilEBHWWrhGc++EP4sjMogbXIGpxSnjmnnUGOlWwMiObhFwav/4J3jLCiGgkoGzz
	rsFAZcB+AF4spiCB631npC8QnhpakL+g/H39sBkvBIqtPC7ImheBgHKBO6gOeF3QH5yNU4Ryx+G
	G4KTeqh75Ficw5lcmOw0lX6q9nz0/nSBwxGsKhVWI62VpBEI5Z4aFFk/ctmGC1283UrAh1RqGpS
	OifiVL81ZIFrrnAWonWO2amU6jelcW8EsJYby6YX3DQmEGoVvn3FFFfA0FTWPROFaC3eFDhdCaK
	jBL2svvJ22HCtseBNdSpvOhHxEqZJ2dsJnFAjXHtU3g1deMJVOmybqEDP6PEzX5dGkRuL7IX3PC
	FI9r7NHKP5+kyVSSC
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr9320928f8f.26.1796925124751;
        Thu, 10 Dec 2026 09:52:04 -0800 (PST)
Received: from localhost (p200300f65f125a08aaf95971aa3b7ddb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:aaf9:5971:aa3b:7ddb])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e027be5d60sm15553393f8f.16.2026.12.10.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:52:04 -0800 (PST)
Date: Thu, 10 Dec 2026 18:52:03 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Sumit Semwal <sumit.semwal@linaro.org>
Cc: keys@linux.kernel.org
Subject: Re: key update request
Message-ID: <axrmZci6e6M6BWNe@monoceros>
References: <CAO_48GFaHhWHxovn-PrFnaJFvQ_YWTFcU8=NR2gkt_yvK36JhA@mail.gmail.com>
 <axq2xlm1muGO7nsY@monoceros>
 <CAO_48GGpUGy1=YL+OD_8pLAgyEVkAQzayT6wmuxkT9EHM43D2A@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="xmrbsoz7jxqhdpgn"
Content-Disposition: inline
In-Reply-To: <CAO_48GGpUGy1=YL+OD_8pLAgyEVkAQzayT6wmuxkT9EHM43D2A@mail.gmail.com>


--xmrbsoz7jxqhdpgn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: key update request
MIME-Version: 1.0

Hello,

On Thu, Dec 10, 2026 at 09:50:26PM +0530, Sumit Semwal wrote:
> On Thu, 10 Dec 2026 at 20:05, Uwe Kleine-K=F6nig
> <u.kleine-koenig@baylibre.com> wrote:
> > On Thu, Dec 10, 2026 at 03:02:37PM +0530, Sumit Semwal wrote:
> > > -----BEGIN PGP PUBLIC KEY BLOCK-----
> > >
> > > mQINBFEhAggBEAD2UxwVDqsqud2IJwRVWRgbN7+6EMSje0A7UfSW5aoZ7YyJ1wyf
> > > lrJ6/cPQ6btp079SNFABRRDZIBzq5Vc2HuuWdSxYp2TcxfrefIyZkIc1GpGhiXkI
> > > [...]
> > > 9gNUubuEfYEkf8IbAvr9oiU4MXrUWiWwDJ9k5OrkFAYjG2j0ANVmDliw8fuA6QsP
> > > JVzpQhL1m/7W/QWzEfOQdblVpS4GB7E7voJt10pV7FLkxmM=3D
> > > =3DbNp9
> > > -----END PGP PUBLIC KEY BLOCK-----
> >
> > `sq cert lint` is not happy about your certificate, it says:
> >
> >         Certificate 01BEFCD5AC2E7E5B contains a User ID (Sumit Semwal <=
sumit.semwal@linaro.org>) protected by SHA-1
> >         Certificate 01BEFCD5AC2E7E5B, key BEF582D4ED5489F5 uses a SHA-1=
-protected binding signature.
> >
> > . Note that compared to the current crypto drama where influential guys
> > cry "alert" and "danger" (preferable in all caps) if you're using
> > rsa2048 or ECC P-256, SHA-1 is already frowned upon since longer (just
> > not that loud and high-publicity).
> >
> > See
> > https://lore.kernel.org/keys/fxotnlhsyl2frp54xtguy7ryrucuwselanazixeax3=
motyyoo3@7vf7ip6gxyvx/
> > for the glory details and a manual way to fix that and/or use
> > Konstantin's scripts in the pgpkeys repo to fix your certificate.
>=20
> My apologies for this. I've fixed up the certificate. Here's the updated =
one.

No need to be sorry, great you grabbed the opportunity to improve your
certificate!

Looks fine now, I wonder which path you chose to fix the SHA1 issues.

Best regards
Uwe

--xmrbsoz7jxqhdpgn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsa5sAACgkQj4D7WH0S
/k4BDwf/Rc5DcGOt8I59YKCpnqxM5oCehayNWn/FOYHouIIrwawNtCh6aXvhltUE
98FdqYWf/bVG3N9LR9J6azvOe0jQM3nZGywjhkGgYgX62PoPDtCRLluowRKDdg/7
VZ2ylKTIjO2LpZrXkyDntEXS7Ps0ISOb0/rP+f0KIbC1h5KA1VS5VheZuwX7ALA3
ho+5Sp9U3TJ7L2bAzAJCP8vs5Ar9nuw1Vi1gSZ4OkDoq/s5FPvrhyf8vKPRIUguj
QwJWdAsEP4ihZmlblHIPHBuZnqLT20Y548HpuHjo9TDyBi4H5xvhejqSn6l8U6o+
M9Cm5S67EY8od5lszdCIV92XmeMfMA==
=xbtY
-----END PGP SIGNATURE-----

--xmrbsoz7jxqhdpgn--
