Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228253;
	b=YaJcVyshVHbyEQa5PPd9K3QpgcyjEzaE6mATFbxDyP6IaTynkG2CnjR7RYNsgjJQo66e
	 r0fLFEkHv9MpJTKSZliHUY2L0nM1xCucNAHwGa0zQphCn4J4J+F6RPI9yx9+dAXapOfrs
	 RF6BzB8pJYNpDz2Ph0vhAriuWhpHJQ1JTY2t764XPG+PdD7NDPhUqhwqR4duN+EfRbRmj
	 Dw72NpZqNXC5UFJKI+/A8f6BNsx1sDrUDVy4a3JVXtP03gILgoo8Q3+mfwgyke3jl3sfp
	 MaOwLT1pBfrkjCSynzuXhskxIQe5LJ913ISqtdznV0Z34Fhlg668eS7J9YLAm07a19w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228253;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=x5otJK8R9+Fx9TdEg+4O81fcAleVHEWaTfH+Hjj6pPU=;
	b=qYSA7yRyurcO1b/nUDmRHuzDJ16FXCP2FNhRmNnTsdx/ByWxEnraqUovrBNhT1feRA04
	 4UwPErgEEQTVAMgLuUmlwW+B9c2QeX+2lfP5eXUTf/YJyZAxLDpJcOFQVVf+BckUoKtLy
	 3o62u+7TQ8vOCqrM3bdrKkljFtDb8AyETshCgB+l7TuM1DXY9rCv0/m4f9yH9mNzhaJwb
	 VOkQfNN52735mMyK/qyUgPAnaTw4Yxbxa18KvQ+vg/Hj4zO4XqMlQO25+MyJi+JU3IkqE
	 mXKVBSzoZlMEf6k6A9NsCUm11fVYoPwLmo3se5wt5g5uaJB5gKGRPpfVjDt9eRPcibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7891C606A31A
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 16:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7891C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3AC7968BFE; Wed,  2 Dec 2026 17:17:30 +0100 (CET)
Date: Wed, 2 Dec 2026 17:17:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: hch@lst.de, Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v15 00/10] migrate ocfs2 DIO from buffer_head to
 iomap
Message-ID: <20261202161730.GB4462@lst.de>
References: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Not really an expert on the ocfs2 side, but the iomap interaction
looks good to me.  Thanks a lot to both of you!
