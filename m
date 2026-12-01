Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148116;
	b=WuvHXzOEP0IliyTzyPVDtZKt+ip3HcgQatLaU9/v5yzQDwpz/0OnKtdQnUufuy+mqC5h
	 FgUHByUhlYSvI6AbvvS4wqKNKUXOqv2C1+7U0ZzCiCzcdQaR2eWW1qppl7tGVcinH+HOp
	 6AFs+UiP3IgkPsCfOb77HqUx2eF/Q6HSeU68/96inwtqef+5g4KL8mra2aChErCG5/2B5
	 ZRplFx3+TvfhwL0Xx4SkLT9tJUy2QQxXvJ8lgxBAwDlO0GHm0yIhMhT5lU4BBdqyAMnOv
	 TfNkP7m5zuJths9xuCLEwvfWOXDSAkDQfJ7FgWxk+Qw51gb1l/EiWglk+GhgYOgz+qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148116;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tpoBHeRQ8W+vpHfH2lllc1AMqjrCfzzz2sPXpLr/rUQ=;
	b=YxUcD6G6BR1KqdsiVeGSu29aaHJ5tRJzbyMdhSEqVSD8GMVZ/sTBKlQ0MgXKeqBGJvpr
	 h/LBsketgzyzZCREBwkqmHA02eT0xTfNhVwvQMBtOIn+HUilbBkEEWYCMyNr0QgDtU1o1
	 VIJDRq6/xpFH8fck0lvmQjXEgzBzhF+TmLICMUn0lnBg/06EtgBz3Sa50f3tYENtUo8U7
	 rnX2zALL1O46s6AdNd3anptxJcLJiahKEEB0PgTqqOKwGCk4+sym14VNdVPmanWx0RM2F
	 BtC5NL5KK7eIdmJtPnP3XpcrWZ9ZzAagRHIx0WA+Q7xfFSA1eyCvwld/3NYXPsKL4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Yn8lMg5x;
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0FD606A31A
	for <ocfs2-devel@lists.linux.dev>; Tue,  1 Dec 2026 18:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E0FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Yn8lMg5x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796148111; x=1796407311;
	bh=tpoBHeRQ8W+vpHfH2lllc1AMqjrCfzzz2sPXpLr/rUQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Yn8lMg5xX01xzrS+cc/I1oi97UZFlQtxzx7ZM8+BpUTk/J+dFVbhKfaymxXdRSw45
	 IkXIUcvCdIs15ClBTJB/97v4HbjUrdpvLnyPO56kfzHHjNLYRc3x+N98neKL91OEno
	 471w7XruhpcI6ShBM8ZOi0eD3X1Xl+h6/EkPANDIMI1aDI8+gXrPbZ2GfgcR2b98vc
	 OMfIWQxodrLRo0NHB20IN01EZ4RhvgxP6wjG2XlYJpQp77ud6cLQKdaOOi/omdw/rg
	 gQQ+mBYopDR3aKHlthbeQ4EJS7wZ0pJ7GIJKQNuhXcPO6TpIGrJL7zMRYyGvgnJEeU
	 avuODTGJAKfvw==
Date: Tue, 01 Dec 2026 18:01:44 +0000
To: "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>, "heming.zhao@suse.com" <heming.zhao@suse.com>
From: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>
Subject: Testing OCFS2 on Proxmox VE kernels, and a question about AI-assisted fixes
Message-ID: <vwp3iwzYSFQ8ulDn5er-MQPln54U5gIfALVWz_C0a9iGXz4izKgIcMM9m7NoxeJZQBlZMO_JoEcnoh0lakiAFiO5FR3pczbdavl237cxjf4=@pegaprox.com>
Feedback-ID: 208290179:user:proton
X-Pm-Message-ID: 7ee66433b32e5dcd7d1273090cce0d59702ef3aa
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Joseph, hi Heming,

I'm Nico from PegaProx, an open-source (AGPL) management tool for Proxmox V=
E clusters.
We are building shared datastores for PVE on OCFS2: o2cb with global heartb=
eat on the data LUNs, iSCSI and FC SANs with multipath, qcow2 images and re=
flink.=C2=A0
For people who leave VMFS but keep their SANs, it is the closest thing PVE =
has.

Since we depend on OCFS2, we would like to help:

- run our checks on every new Proxmox VE kernel and report regressions here=
, with a reproducer
- test patches on real multipath SAN setups and send Tested-by
- fix open syzbot reports in the code we rely on (trim, refcount/reflink, t=
he allocator)

Before we send any code, a question. We develop with AI coding tools.=C2=
=A0
Every patch would be reviewed by one of us, carry one of our Signed-off-by,=
 and state in the changelog which tool was used and for what, as Documentat=
ion/process/generated-content.rst asks.=C2=A0
Each fix would be tested before it reaches you: the syzbot reproducer, a ke=
rnel with KASAN and lockdep, fstests, and a three-node lab with a real SAN,=
 multipath, node crashes and path loss.

Would you take patches made this way?=C2=A0
If not, that is fine, and we stay with testing and reports.

One thing we already see: on the 7.0-based PVE kernels, O_DIRECT writes thr=
ough io_uring that grow a qcow2 image fail with EIO when OCFS2 runs in clus=
ter mode on a dm-multipath device:

=C2=A0 ocfs2_dio_end_io:2419 ERROR: Direct IO failed, bytes =3D -5

aio=3Dnative and aio=3Dthreads work, local mode works, o2cb without multipa=
th works, and ext4 and xfs on the same multipath device work.
It looks like the write half of Proxmox bug 5430, open since 2024. I will s=
end a separate report with a qemu-io reproducer once we have confirmed it o=
n a mainline kernel.

Thanks for all the work on OCFS2.
Best regards,
Nico

Nico Schmidt
Project Lead | PegaProx

E: nico.schmidt@pegaprox.com
W: https://pegaprox.com =C2=B7 Docs: https://docs.pegaprox.com
Code: https://github.com/PegaProx

PegaProx =E2=80=93 Free & Open Source Datacenter Management for Proxmox VE =
and XCP-NG
=F0=9F=92=9A Support us: https://opencollective.com/pegaprox

=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=
=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF=E2=8E=AF
Legal Information:
PegaProx is a project fiscally hosted by Open Source Collective (501c 6 non=
-profit based in California, USA).
UK Address:
PegaProx
4th Floor, Silverstream House
45 Fitzroy Street, Fitzrovia
London
W1T 6EB
United Kingdom


IMPORTANT =E2=80=93 CONFIDENTIALITY NOTICE:
This email and any attachments transmitted with it are confidential
and intended solely for the use of the individual or entity to whom
they are addressed. If you have received this email in error, please
notify the sender immediately and delete it from your system. Any
unauthorized copying, disclosure, or distribution of the content of
this email is strictly prohibited.
