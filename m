Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795605217;
	b=gvX2r4DPrlVBZVi6ReOcHzxTrcTMYJFj/7fluZsouYSPCa6RBDfpAUmZj/N7q66yID7B
	 cOzuo9YKMnXc+0KDvBkUokCDmXDdtrs6beDX764HLIInd2Tz47XQVdhKlV6TpvLX2uRiD
	 LIQBsoovkiHsua9Fo2Op7avMd+lvuAtjbwOfQmdhziCrSIC7iv6Wh61Hg1+yiMZ1Tp3tX
	 WzzNEanHC9Wh+Gquu+NOWg0zK8qEFT4KjT+rA3PBeMfPTeDwFraQyPFOCtd2gnVEeq6Fc
	 7I+xa9A+wvKqV5da3GngwgE14MhOE2hBo+bTTxbtjloZVrq2oQW9zHy2DnMU2qE6Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795605217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jltkZMiJ1xaUMEOIKVA7Bn+5rPPcd6XkX0cvBJL/bIk=;
	b=COpieMfOyo0F1PEgwv/YUFpbEQqZ+enTvNTw2JoF8KU0ZZUuV7mkoCXmaoBjWMYA1Vju
	 MyclnqPCFBWP4LGFSwy8amURuzRX9ReWSguHZ8/PRRpMvc3ry1g+Y2ZM8XtXNgo25cvZR
	 Bvf9vNKddvh2nKegB2jtdz4fAjyyBmBnSAap7jTzugrqaZg1jPCwjd4BwRM1Gqzf+41Wd
	 8nyNNPHbuYHrUKc6R13blP9uO4RmXUv8aWbyjM86xmlVnaMFLJG6xtMaimGsVOY5fx4Ed
	 /4eUyKNnQ9N/i0Va3Y40H58gv2tQROBjOtAW8Cf67kyxB3cgJiVyV66oJlkw/Tvq5QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OiuDg5It;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C4D606A339
	for <keys@linux.kernel.org>; Wed, 25 Nov 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C4D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OiuDg5It
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so51520725e9.2
        for <keys@linux.kernel.org>; Wed, 25 Nov 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1795605215; x=1796210015; darn=linux.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jltkZMiJ1xaUMEOIKVA7Bn+5rPPcd6XkX0cvBJL/bIk=;
        b=OiuDg5Itsz1w5YlpgZkoZEfVQhmzFszf9Xf++Gs2hwUUA8fxJxG4FpKJNyOal0Rxm0
         gGCVLmhHCfDCnxGduvFZ39BBU70i6iLzC7o8jQpau6Gx7WN7N4jExCLYlAJWUy1qC/+H
         /gOVHzPTorkuI2zIoPanw7w1g9lMNkQJB7rD4rkbrfieBvoRqhYms4zvKZzihAHUmFOr
         nPCldP8oO1TTZhN4eF6G9M99vI75fL8qgnppXK60iLBGTbmV9ePjtlwewlNwYhabiQ/z
         u3Ix8s7XIzakg53dC1NnjRS+WGVMtUtqz9mgYFU67bpuUimts6SY64UApO7v9b9nj9ur
         Dzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795605215; x=1796210015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jltkZMiJ1xaUMEOIKVA7Bn+5rPPcd6XkX0cvBJL/bIk=;
        b=izziPmWuE8tEd9eNp1Xir4dgdUJjU4CRcJuEWlhfBd8b4oIcZDMhHTX2Mk1tb0QpPK
         EX/a84ZjZGxY100CsVY2r68tBsLCHo5/0UA6WZdRLw/yN4edTrSAoAADX5Rb8QFn0xMk
         wkLPo9Kfn3iylqtb0eG3ThImkvfsDBhdweEZXwQLh4JVXmyJas55zEmRGebPmvQ5U48b
         bkxdBw54FvV6LG1ChyOqBlAdfuIL8Kjo+3zBM2ejfb92nGX8E3BpJjnIJuKhISJJGkmF
         YP/jpTffSIUo4HCtunFCd3QaTPbZTrOTIgpYJz73F3jpCJrG74n27KZ6+kj2bBiP+pri
         UOow==
X-Gm-Message-State: APuU4Z/+nJhg/GggVRh2rINIeOe4ZHWE6iiH9k3PBcE0Juh51jPRkqpK
	O2LH0oCTfWqD+5nLdW1d56JCOC6C/9lY8s1PiZu0vP9sEQf5PQnz9Sx3/zfy2OChRyiOT82U62+
	LqtDN
X-Gm-Gg: AZFdTZfxcKEVNwjaEGzepw9ksKIjFI0/iBvTUAtbEmDTmd/Ga0clkB3S+T/V02rZgGp
	vQp8DYVfQh+KDvPsqY2JmXpZfs2fWQ0dU4pVRQvXGiKiZwjm06KxGG+kDIoRjIoI2wsLUe9S4wj
	QA+PhXNQ5pLHqVLa+FcYm//1Rz3+GPmzc0s6yd3+FLR+tEfhFVaOdLnkREnlY/7/ZJW9/fFJ3dC
	6PZ/gCUtOwOxMKpOzROVyxGcHFmjqOKCZpBSiSJnchTK21RgGYREXzG2hTQhGFgrKRkNV8EuvhR
	EshHtfLxgRC1hpL3M3inMs41hmazgDh6LO37RoWi/nB8JVHh0zriyS+ZDIGyUCH2A2GSMlSQCeZ
	Z5AAAMD5D93x/nM8wnIZ3sydZFNBWLIvF4Ky4uD3VcMKCeyzxW/WRONnHPALbUrR11+XHIZWov4
	ENY9pNPF+2bDc/+rXvzKPXjnIpqnPCxAtDFY0B2ELpTJtzDNakqKRwk5e0nC7SF7hrOtem3dvKf
	+NRltMgp3tQgHxJiiyLU/XjWDOoGU8aCwu9qaMiXXVvpV5mcHMY9FTVg2HT/HfiYROIDqAI4B2p
	K1yY0L9EN3K53RbvgR9WnxerVSc14Wfllto5PPMk04dC5dZ/5b7JKHXUXXSsKmX/LW5j131W5lH
	m9iV7UskCwtSzuzTK
X-Received: by 2002:a05:600c:3103:b0:4bb:69d8:3e92 with SMTP id 5b1f17b1804b1-4bb8881f095mr364726005e9.29.1795605215077;
        Wed, 25 Nov 2026 03:13:35 -0800 (PST)
Received: from localhost (p200300f65f19a9043ef7230869dfba63.dip0.t-ipconnect.de. [2003:f6:5f19:a904:3ef7:2308:69df:ba63])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6b2052c8sm33774975f8f.41.2026.11.25.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Nov 2026 03:13:34 -0800 (PST)
Date: Wed, 25 Nov 2026 12:13:32 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: keys@linux.kernel.org
Subject: Re: New Key - Loic Poulain
Message-ID: <awbAcbfdzc_LUqQY@monoceros>
References: <CAFEp6-1ZOr_ULkMyikjrUKLsJwcZS3-o09De00AEphEPCyd=YA@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="7he4mwve4br5dzoa"
Content-Disposition: inline
In-Reply-To: <CAFEp6-1ZOr_ULkMyikjrUKLsJwcZS3-o09De00AEphEPCyd=YA@mail.gmail.com>


--7he4mwve4br5dzoa
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: New Key - Loic Poulain
MIME-Version: 1.0

hello,

On Mon, Nov 23, 2026 at 10:22:22AM +0100, Loic Poulain wrote:
> Hello,
>=20
> Could you please add my key into the kernel keyring (BFDF7094AC50A7FF)?
>=20
> The same has also been uploaded to keys.openpgp.org

FTR: Konstantin already imported the certificate from the submission
without Subject. There are no changes in this submission compared to the
previous one.

Best regards
Uwe

--7he4mwve4br5dzoa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsGwtgACgkQj4D7WH0S
/k7jkgf+KRuY5t/9Yf5jmWS8+TkBMC5wHYhSX4Ky0KHyotTIm2sR5iIadtsbJkXC
FR5TY8QKgbBpnXARyLnfNUJpP/rV3JND8Og0GIzBXH1hF+w1bveTA+jQ6Yn1X8Oh
BSBDU19M7qBCn19y311fiixo+mvfOQj4Rt2mVZgLY6hPGjzv2Tel6C3Z4wSQqsLA
D/INJJdQj3zkbkET0JRxAEo3Rpe3m8yST3hx7bT17Z1aCA12bG+JzZWJktoSwL3E
mQmtXvNXwEi9Xkfi+4PmYhXbGn8ufhQW8WsxIH/tw8iVr1sM89pU3YGotoI8+mEw
IX3xswiPyZk+y4pDPDBDCdtwwCZtHA==
=ogNS
-----END PGP SIGNATURE-----

--7he4mwve4br5dzoa--
