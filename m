Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450982;
	b=RTNBhJglPDsKcV3w1Z6tYuskXN11Hho7bjH7jL//ZeQgMfs/CB/0ZJVMuHHoBB/lrm6N
	 2PuIDa/ziU6DYT56J6k/Hbo0sqGlZluSfJr0zISgQevpEsxnqMVJBLY1fTZAoapD3E6Hk
	 GGf6FzBp7Sx/aRcz6eRX/DHYkAsmxrEFC51iVgkDZ7qStzP4vMHmRGK6bKimBAvqvl64E
	 MMTIZsSQUfM06JE5XtiI/gTlujTJzOxaDCce3mhQB4xl85PbxNoJO7XJK9eRY3ZGMWFGX
	 Ov4iSlbanrz9OPiTiVzH9/qqTh25k8tBum09+igcQE4HgsHME35P8DWjLEPrleQBRHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450982;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Sender:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=e0b+zrf09glFgXMCRKwDCH5ST4MljD0CaoLemvkN6lI=;
	b=wxd5ZLchag+1vuVq5qKOSkr9GkBtqndZ4sCFziR54jrQXrqb9xFU5CRvKoQQLawY7C+g
	 5+HYaL+ZlGWDuq36SaD8XJqfFDrjnA8h3r36zApAkVFknMgfbeUf6/tTfM/uaqnuUjtDU
	 NMAjjTAgGi/acwuhBIuguQzugQp753GFXx6yejye3cRXUMQsRjFwPYspB+2Qaf4NM6dVn
	 gVNI3x6IKPAdXfuYl95Z46f6/CQgWFK6LriCYovC/R7TUPHiorQtXD3ndf71ZW2TKXa7r
	 tg36xLdWRJTYND5PH2w0S+L99/NoDqBgWzJ0N/i9n7Gqdj+M6l93aggjFYhdEPQ47zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEJAEzBy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CEA606A31D
	for <keys@linux.kernel.org>; Wed, 16 Dec 2026 19:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEJAEzBy
Received: by smtp.kernel.org (Postfix)
	id 776311F01562; Wed, 16 Dec 2026 19:56:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797450982;
	b=1ATfrsDKsBrlgjd2JXR9kebHqYHYrvSFwsNUd6qf3aHk5sNll3xDtGyFK4/auJ/VW2ZJ
	 rMM+vM4nQSE8hVwBvrKOCWXC3AwdC988foFrovAhrxFNLLp7rfLp85KEoEWuAxek9J8H1
	 yxs7pCAf9egMv50aUvPi1YSxP+xLE1AQA5JKChXUg9i8mB0zpBFDC6xxP6lwhrQi8RuMi
	 PxfkM90o7/YNLR1/apaoipt2ZvXOpVo7VJCDplM19abgigVZTuJ5nDU5sDlb/wq5+HEzK
	 N58Tke/3SqKZudIWP0/vNjl4ZLiUHSGAuPhIoLjOq6MjS2HB+gi+8JC7iHPsD8zpiww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797450982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e0b+zrf09glFgXMCRKwDCH5ST4MljD0CaoLemvkN6lI=;
	b=ysr0OoAD/lgpfmZe/XtO1MRbvohMOHQpafi9aO5K/xhaEoF9lprE7aUslU2Fx3NGMwwe
	 0VlR5vC6kfdkM2N9/6K43av48FbOJmgkH2JcOF/UhQaIdpOqTfZfQtX96+KQ8lcqksFzW
	 CXhultlaZJQLZpV00WmjLUtXLS/Qry7vEIbBRJecnEwfNg1O3g3KjnAsfEYxuMZL7zg4o
	 opRWgYqJmKokFWj3Q3rwVYCru2x4y5ejsR0T8dloKb2R4xTdJxWjNBE0HNu/lEy4+OjUB
	 AF7sAqw9O3+A6GQy22uEndTNLBLr8rwJVdNbJx9jYxSeX2mRFBXoOxqu4FefWozQSaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEJAEzBy;
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B036F1F00936
	for <keys@kernel.org>; Wed, 16 Dec 2026 19:56:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEJAEzBy
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org B036F1F00936
Authentication-Results: smtp.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560211b9935so355291cf.2
        for <keys@kernel.org>; Wed, 16 Dec 2026 11:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450980; x=1798055780; darn=kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0b+zrf09glFgXMCRKwDCH5ST4MljD0CaoLemvkN6lI=;
        b=OEJAEzBy5kQd4xwCtFrfamFQCvnlKwi8qCpGrF7X1obIXpAsVlqmNvHDQqr3goZFLw
         ACnTzUfP3IK1WI+Hki4kjlrBQUDesBwN8WTf6+RIGkUq3xKQTav2W5cob0BiIt8QDLM0
         UEtJVAChzpLhTtoEn1neuWwwxNBFTRYckb72yDDQ1V3hf54S+nYs+Goyln8O/JAYMqVE
         bY9Dh4MFlD8pZFX8sJE/hDb1xK06RknBNREpMB1aDQCI39B6MnoCNf8T1q5yesLHqlk/
         bM9bcsRb6zEeXrDjAvOtFYSgNfB4c6pV+MRCDVcowBavvLi/IK26WmWR7h1D218skWDn
         oQAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450980; x=1798055780;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e0b+zrf09glFgXMCRKwDCH5ST4MljD0CaoLemvkN6lI=;
        b=Bky97ZRArPzej74JCLCOe1e25pKnZ5bBesoOvGtMbdwwyuU3g2ka8LTYI1pqiJAI2Z
         4m5V7pEqPHSSS3UqjK5UKg53i9CPssP58YhHSEPvmItZJ1imGEumxck/J8/kY+ddhYII
         FyMQztrdMEaVu+431+QaFgMyjx+UOlSZsI+iZJznuSQBFm5NCa0+KqT25LzjQ/A/271g
         z1MKN5mlYEqWEUJagwrMDGqOSEsyVzLoDH+fwtoj5o0RGyeVoGfGa4D645744ZWkoLN8
         wWLPP95fwfFXZF35c/z7h1HV98fLHwkvfYGvU5frCIdeLm4VYrEy+4ItoAPY8s3b2QK0
         8hHQ==
X-Gm-Message-State: AB4q+uHp2ilctkFPphCyxPG5LDodQgu5Ru7r8m/Xjm2+LFRcfrovKvZZ
	hbxpuppgJ6X6dBAu+5BEwoBcRh7TqSm2VJP3U/WRPjx4u6oBpz9DdhgnKlUvLA==
X-Gm-Gg: AZFdTZeFEfnshXit/a/2udV6Nabs9x9tKd7hMfRCL6WW0TEQJTM78MnFDYR21I2JW0i
	SDX2uEuTn2LPFm3+jkVUZ2e3cV1sWfjnK/MUKFPHUeI/TWKiUuWihuoQr0Vm9GE/eQ/wXH0t4jI
	fxs7cv+p1ZqYx13ZW2dMIY1KF1M+bKgvtBJ/LqerBxXpGwaSC8UusPiiPRKUoGyqTlH2HxuN4+H
	kgMNZJGzYrEAI0er336LihkB0fAwoY6k9eAVL3mS+njeRB5XGQ5u1vhPR2Uiw0KAg0DryTIvHPu
	B+l/4cw+DquGVb9FaBSxBEyu7v9mziwQ4v+48LiM2HlSuj3jxRRCuqO/BrzRAUZfVfiDa3hds82
	V+JC8vxDoGm7v7XVkLsWH5y1tjhtwg8fv9DoKKPe8pZCBFF+dFiHDMp9pHpLajIQ0MMxmbQ1Et5
	NRu6dAbB4gGtSTqFvw8KZwYG3I4oMAH59i8CvEw0fy/DXWy+3Rfcjtqyc6dc7KS0mNiCD4HtFsk
	hyeF/bGrUiBOPcKcPz3i3F3XWe3SUk9ZJmrsud6izgcrcCJp0+H2zd1jFfMgdkBwCkLWR02MnX7
	ApbhL9RpU7oxNIBqDX47kDFaOYogCVcspc8pNTPbtbqAPYjXHCUcu8TzFLZClSkMnnQpNrskEB3
	nlbZYcIvdCZRPNEHayT/yLZjYSI0doWAKyKHlXy8VUAqZSA==
X-Received: by 2002:a05:622a:346:b0:560:414a:558e with SMTP id d75a77b69052e-560414a5757mr57163021cf.43.1797450980334;
        Wed, 16 Dec 2026 11:56:20 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm26108166d6.15.2026.12.16.11.56.19
        for <keys@kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:56:19 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: keys@kernel.org
Subject: Updated PGP key for jkacur (expiry extended)
Date: Wed, 16 Dec 2026 14:56:03 -0500
Message-ID: <20261216195603.104651-1-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Konstantin,

Thanks for the heads-up about my key expiring. I had already
extended the expiry of the key and its subkey to 2031-02-26:

  6843AF97BA465F26A3690FAE08250084639D2D16

The updated public key is below.

Thanks,
John Kacur

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
thv/7KXLJqUGAB4Mt7zY8kuHT/VqLQ==
=8jHL
-----END PGP PUBLIC KEY BLOCK-----
