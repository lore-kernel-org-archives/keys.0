Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403308;
	b=RolqDFXVy4h0yxucm2p8+L7Eo5PSTKQqcGhOa8nN1/NSiuWMv1RYp2cVHjxVl7YfpWY5
	 LOIhZPX5Ijc7yRdlpt85OYmxtmILE3qobJsRQ3qbufZJCftwrgEW2qBbk4Zv7HzmJLSCf
	 GWNeEtu9AjwwEdK4OPyHpgcG/XkBj9Y6+Z66CJ5J9cdk8MqYgY8aRDpSGFW8GyoO341Ri
	 O2x2P4VaKKTXU22s4tplZnacDzcHYqGBawwozk3E4X2nYgjKhWJaRXQ+gkqV1A0wBAlCf
	 DTxMHL52ccn8QNZ171UrSHss1HbeM/sp4NWF74PG6Qqs/rCXVmi3PfzOnEHHiHZ+XyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403308;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C5maQhJWRxYX69cukTyGrQNTPsnAydE/68qVxeMby0s=;
	b=mn3QQG8zi+Pz79nJMjg4wJ0Hn6BHgzhboofUZas51EmZYeqCWeQXWGCm+s4QY0DDyBNh
	 1BTC0csnQSrzgT7taSMTb+hdMPUsvZRfZokTcGCxo+ZX6JTfkry49c8M8w1fSPGeybc2G
	 x+1tz3lbrwAtgpJssQ22TPOa3SP2FAxQBCWCwkR4jTHRgmQJL6SPIMzRFRaKbBiF1zQ0d
	 DrlcP8XzLaz4cWBIqq6OciVBrSE7oy+dOrv+4te7zxZFfsR9LlaX6IK6hphk1etaC3Vg/
	 c6sdXVmJL3cJdT5T/ZCoIqHwLp6TXxJB/iQu/F3BI9TDuJ+7yZ+LXGVgZB3lRIumc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvkfMmo+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5852E606A322
	for <keys@linux.kernel.org>; Fri,  4 Dec 2026 16:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvkfMmo+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C21F1F000C2;
	Fri,  4 Dec 2026 16:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403307;
	bh=C5maQhJWRxYX69cukTyGrQNTPsnAydE/68qVxeMby0s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KvkfMmo++ivvwFZH2bHeIcZH3Xo6SEH4BfDepCkz2HoSZZPYhUhbq+MqJU9Ru1THR
	 btC0wWQTnrvHS5+9mHiX9dXIP0d9MfAxdrnQwWjnFZf3Ri1kKeOLj6QYhh8coO8rMV
	 qtqeCAatcYjctaG8Uu42vPIBKytG4YSUKc0ERPkirqWiIhmtuMGygFn72xJOCoRPDs
	 dHxaIZIfxiUQo1pdhnkqReGi1t11tqw1+r+qYu9o3s4Ktsdk4IzBQPhpWcBuDap+yh
	 tYDD0MnH3uAyUZY2fdLwXW//lOLR4pu9GCRpgCIjnASf5/32mzPRTSJsu5U1Na6ryK
	 k7SmrwwUtnEjg==
Date: Fri, 4 Dec 2026 11:55:06 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Daniel Gomez <da.gomez@kernel.org>
Cc: keys@linux.kernel.org
Subject: Re: Update key for Daniel Gomez
Message-ID: <20261204-spiritual-bat-of-climate-1d2a6e@toolbx>
References: <acf75759-10fc-499d-baad-1f7549a8686c@kernel.org>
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
In-Reply-To: <acf75759-10fc-499d-baad-1f7549a8686c@kernel.org>

On Fri, Dec 04, 2026 at 10:20:53AM +0100, Daniel Gomez wrote:
> Updated expiration date and signatures.

Updated, thanks!

-K
