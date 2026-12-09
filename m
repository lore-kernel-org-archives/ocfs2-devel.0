Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836272;
	b=GzRWRBOw9zEQhvTPMIe6ml3yWECoXl3y0m3zofDYOertUYgocMRCg9ke2uJ2b0WpKY9G
	 fkP6Lliw5patT+y/Bei1ep2uuBNSRz3sVpVQp3KWAWTVMtqhavr3Qe0vrNwIR2fnn+OwH
	 ECoMtqCYhx9yWk7JtiDGBVvBYiB+oug5mqHAh5x7S2lpV+8ol7YtrxD/3fQPa+c42y+Df
	 v/MlT7s2yjqk7NVYlBkDltjYewWEQHp15as3Qa6S2ygsKUjHWyCw2l3qFewVG7S3Bp3kZ
	 En5Lk6/F71dGuX9MOV8wjYkKsXYpaOtBZeqF+nx3goJsL3Nd6HjmimMSRwq8GjI7L4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836272;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VDfKLBb6VEjUNNV15VTgJ1ZEgYRqw1n5TBRhErqeTyk=;
	b=bJFbb5AuGFVWi771MDXmN6/cPsUngrh8vRO9r0HZ2xPsqPoRH9StR09UTKhbTzhoHcK7
	 KYV9B+TSC55YaJsdzv5V/mI8BS4lJpl0liPet52U5C66F38gUQIDx/1TYMwvrEMJLpKoW
	 2oqoiwSO0ot1iPC4g+XGj97VlxQCPFyVnD1sbQtZWds6Tltulca2x9vtyH7uEa2vjppl0
	 StTRto5/ht5+fWg+jJU9dHorw1mwg5wbnIP7IESjQzhqhMXwIxjeDko+nXfISApalRPA4
	 wKsU1BCKiBBpQpdhyAn7wFQOaplLcHVy5UlL7KxzntlftbA1uLpeG8roAaNSMBtYMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=GrXdC3vi;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70F2606A31D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 17:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=GrXdC3vi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796836268; x=1797095468;
	bh=VDfKLBb6VEjUNNV15VTgJ1ZEgYRqw1n5TBRhErqeTyk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GrXdC3vi3D0T7LrC5Yzhs6qM/mNzimVFgTIUQDbde4pTOga46Lm7uUyM3m/JSIzRa
	 OTJjvgo/kV+sQUP09CItTH0zlTB/Qvk0tK4DKpHKztUnBiFbMsgABV42FInO+IwPhm
	 XnwUic/Cywxpp3H4J+zxMJpj/DNIAfptDTv80qys/D3zsHfAcop+yd//b+v7yUmr+b
	 pWDVTVczANvGprcFzbX8phwtex4MJg0rHHwJe5UEZTMJhFxaGWnX4f3jILwKilD1ev
	 q2ZV4MAUA4As9oz8KMqnnmVMivi5TvX+f+ayZNLZ73uBYcWvUuWIH53Er3Rn9kIZ23
	 Mvn8VOCVIJOXA==
X-Pm-Submission-Id: 4jl2RS3xs5z1DFF7
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	mark@fasheh.com,
	jlbec@evilplan.org,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
Date: Wed,  9 Dec 2026 18:10:55 +0100
Message-ID: <20261209171037.3490760-r-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <d60e848a-38bc-4cdc-aa0c-672f46778c15@linux.alibaba.com>
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com> <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com> <20261208151818.1285108-r-nico.schmidt@pegaprox.com> <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com> <d60e848a-38bc-4cdc-aa0c-672f46778c15@linux.alibaba.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/9/26 14:02, Joseph Qi wrote:
> I'm afraid neither of them can be backported to old kernel. And I don't
> add Cc stable tag in each of them.
>
> So if you want this fixed on LTS, it needs a separate patch written
> against the old buffer_head DIO + ocfs2_unwritten_check path.

Hi Joseph,

thanks for making that clear. The patch in this thread is written
against exactly that path, the buffer_head direct I/O with
ocfs2_unwritten_check as it is in v7.4-rc5, so it may already be that
separate fix. As it is, it fits the trees that keep the folios in
w_folios (v6.14 and later); for older LTS trees I would prepare an
adapted version for w_pages.

How would you like to take it: reviewed here on ocfs2-devel for the
LTS trees, or sent to stable@vger.kernel.org once 9/10 is in mainline,
with its upstream commit noted and the difference explained? Either
is fine with me.

Thanks,
Nico
