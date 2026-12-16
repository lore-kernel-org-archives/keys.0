Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452108;
	b=AY16AvTYmly1LGXlmubBumsfmNY3YovWRNdLcmWLsWcwFCpoj5NJcyDEvKKD0KTxH2D9
	 2CuojEYqjWRp0w04JCnZKiyzHRiM2mpvU85XB2dWWAPnFiQlk9gNPgYXktdt2gQIPnFG7
	 YBcLywUzi01rKjHlCR7+cUap6mu8gnL4monGbMER+bIHQ1/FMaDRbUxfdyBcj0EtW5Ccr
	 +4qb7re3Me+QLDP2HPqhKT9lls/ciXmUmLuBYioCmKNCV0aSkC7lVBH/KPMVOwqLNR67M
	 Iuxnw3/avQWETdSFoyxAufhnbAzobHbMZ8kAoiuhdWmJUt6ixQRlqqQY7wHklXL++2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452108;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=o+uXsS2cw/OiRQB9UV1eNKhohdAsQUDUoH4VTLrm23Q=;
	b=EqjOhmgbj7KH+HFMj3tsHQ82wgWFHmoldJM8Kuv6/di0oVJdSP0bSOaPiDSAf5KO2SH+
	 oc48+a3HJJsCwjbHCRoxQTIcwkgZiOv+LkJVX0wWigkOM5wrI1yEjCPE2ba4+x2dJmh+9
	 WtsNg9HATxQAs9LQHjIQlCVXSZ+p1DkXCzx89xXbvSWTLEjlH35VMf6huQ8QZJQ1LYkAC
	 qV4PfM4ZQ5FVucafiWMQk9RocGKKDezI4NDG9637AdrVcbMAQFFXTLNekHDEUtcCMF15W
	 rvsiR4ArR9HU/Owaq+kIzJ0bcI6P8CKM3YxyQ5PdP8i2BewOr5qdz0HVFxZYlwupT5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFDeFSbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1DB606A33D
	for <keys@linux.kernel.org>; Wed, 16 Dec 2026 20:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFDeFSbF
Received: by smtp.kernel.org (Postfix)
	id A24191F01565; Wed, 16 Dec 2026 20:15:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401081F01562;
	Wed, 16 Dec 2026 20:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452107;
	bh=o+uXsS2cw/OiRQB9UV1eNKhohdAsQUDUoH4VTLrm23Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SFDeFSbFv9pr1uafZNZ+cEmw6XngPSh8mIVdALYSa40VXgWTdC1WRjlWYSZGi6qcL
	 P69M36PxuhlZLBLlQRlCuyf+FzyA3Bl61Q6T+5p3g7Uy6ckztrlxvPXwaUAsUbnbCc
	 v2TcCImBUReQcA0Aeo9gi7BEOj5Wq5Sy1Vm7QL6dX9D4uYoLVlvSBTv91WpMe0mYte
	 jMpzdMYV0zoIHz35oaasvGZVuMzPzKTowpTvTr2UDe6sNZDQMy297bVxTRJWLio7JU
	 78y7ZwHCvt9rzDV5/RcispVor5No2pdnoOVXG2ZuoIjpX9X+rrr6CQbTowPvhTPifZ
	 ddtNd+KZTyFNg==
Date: Wed, 16 Dec 2026 15:15:05 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: John Kacur <jkacur@redhat.com>
Cc: keys@kernel.org
Subject: Re: Updated PGP key for jkacur (expiry extended)
Message-ID: <20261216-humongous-rational-sparrow-71d3dc@toolbx>
References: <20261216195603.104651-1-jkacur@redhat.com>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216195603.104651-1-jkacur@redhat.com>

On Wed, Dec 16, 2026 at 02:56:03PM -0500, John Kacur wrote:
> Hi Konstantin,
> 
> Thanks for the heads-up about my key expiring. I had already
> extended the expiry of the key and its subkey to 2031-02-26:

Updated, thanks! The kup sync runs on the hour, so it may be a bit until the
key is updated for kup uploads.

-K
