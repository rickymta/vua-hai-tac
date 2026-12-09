package MVC.view.component
{
   import MVC.model.ArenaMainDataProxy;
   import MVC.model.GameArenaProxy;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ArenaPlayerInfo extends UISprite
   {
      
      public var dengjiSkin:UISkin;
      
      public var dengjiLabelSkin:UISkin;
      
      public var nichengSkin:UISkin;
      
      public var niChengLabelSkin:UISkin;
      
      public var shengWangskin:UISkin;
      
      public var shengWangLabelSkin:UISkin;
      
      public var dangQianPaiMingskin:UISkin;
      
      public var dangQianPaiMingLabelSkin:UISkin;
      
      public var wodelianshengskin:UISkin;
      
      public var wodelianshengLabelSkin:UISkin;
      
      public var zuiHaoPaiMingskin:UISkin;
      
      public var zuiHaoPaiMingLabelSkin:UISkin;
      
      public var zuiHaoLianShengskin:UISkin;
      
      public var zuiHaoLianShengLabelSkin:UISkin;
      
      public var dengjiLabel:Label;
      
      public var nichengLabel:Label;
      
      public var wodeshengwangLabel:Label;
      
      public var wodepaimingLabel:Label;
      
      public var wodelianshengLabel:Label;
      
      public var zuihaopaimingLabel:Label;
      
      public var zuidalianshengLabel:Label;
      
      public var jingjiPaiHangBang:TextButton;
      
      public var dengJiValue:Label;
      
      public var niChengValue:Label;
      
      public var woDeShengWangValue:Label;
      
      public var woDePaiMingValue:Label;
      
      public var woDeLianShengValue:Label;
      
      public var zuiHaoPaiMingValue:Label;
      
      public var zuiDaLianShengValue:Label;
      
      public function ArenaPlayerInfo()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.dengjiSkin = UIManager.getUISkin("areaBack");
         this.dengjiSkin.x = 0;
         this.dengjiSkin.y = 48;
         this.dengjiSkin.width = 187;
         this.dengjiSkin.height = 27;
         this.addChild(this.dengjiSkin);
         this.dengjiLabelSkin = UIManager.getUISkin("title_bg_2");
         this.dengjiLabelSkin.x = 4;
         this.dengjiLabelSkin.y = 48;
         this.dengjiLabelSkin.width = 63;
         this.dengjiLabelSkin.height = 26;
         this.addChild(this.dengjiLabelSkin);
         this.nichengSkin = UIManager.getUISkin("areaBack");
         this.nichengSkin.x = 0;
         this.nichengSkin.y = 88;
         this.nichengSkin.width = 187;
         this.nichengSkin.height = 27;
         this.addChild(this.nichengSkin);
         this.niChengLabelSkin = UIManager.getUISkin("title_bg_2");
         this.niChengLabelSkin.x = 4;
         this.niChengLabelSkin.y = 88;
         this.niChengLabelSkin.width = 63;
         this.niChengLabelSkin.height = 26;
         this.addChild(this.niChengLabelSkin);
         this.shengWangskin = UIManager.getUISkin("areaBack");
         this.shengWangskin.x = 0;
         this.shengWangskin.y = 128;
         this.shengWangskin.width = 187;
         this.shengWangskin.height = 27;
         this.addChild(this.shengWangskin);
         this.shengWangLabelSkin = UIManager.getUISkin("title_bg_2");
         this.shengWangLabelSkin.x = 4;
         this.shengWangLabelSkin.y = 128;
         this.shengWangLabelSkin.width = 63;
         this.shengWangLabelSkin.height = 26;
         this.addChild(this.shengWangLabelSkin);
         this.dangQianPaiMingskin = UIManager.getUISkin("areaBack");
         this.dangQianPaiMingskin.x = 0;
         this.dangQianPaiMingskin.y = 168;
         this.dangQianPaiMingskin.width = 187;
         this.dangQianPaiMingskin.height = 27;
         this.addChild(this.dangQianPaiMingskin);
         this.dangQianPaiMingLabelSkin = UIManager.getUISkin("title_bg_2");
         this.dangQianPaiMingLabelSkin.x = 4;
         this.dangQianPaiMingLabelSkin.y = 168;
         this.dangQianPaiMingLabelSkin.width = 63;
         this.dangQianPaiMingLabelSkin.height = 26;
         this.addChild(this.dangQianPaiMingLabelSkin);
         this.wodelianshengskin = UIManager.getUISkin("areaBack");
         this.wodelianshengskin.x = 0;
         this.wodelianshengskin.y = 208;
         this.wodelianshengskin.width = 187;
         this.wodelianshengskin.height = 27;
         this.addChild(this.wodelianshengskin);
         this.wodelianshengLabelSkin = UIManager.getUISkin("title_bg_2");
         this.wodelianshengLabelSkin.x = 4;
         this.wodelianshengLabelSkin.y = 208;
         this.wodelianshengLabelSkin.width = 63;
         this.wodelianshengLabelSkin.height = 26;
         this.addChild(this.wodelianshengLabelSkin);
         this.zuiHaoPaiMingskin = UIManager.getUISkin("areaBack");
         this.zuiHaoPaiMingskin.x = 0;
         this.zuiHaoPaiMingskin.y = 248;
         this.zuiHaoPaiMingskin.width = 187;
         this.zuiHaoPaiMingskin.height = 27;
         this.addChild(this.zuiHaoPaiMingskin);
         this.zuiHaoPaiMingLabelSkin = UIManager.getUISkin("title_bg_2");
         this.zuiHaoPaiMingLabelSkin.x = 4;
         this.zuiHaoPaiMingLabelSkin.y = 248;
         this.zuiHaoPaiMingLabelSkin.width = 63;
         this.zuiHaoPaiMingLabelSkin.height = 26;
         this.addChild(this.zuiHaoPaiMingLabelSkin);
         this.zuiHaoLianShengskin = UIManager.getUISkin("areaBack");
         this.zuiHaoLianShengskin.x = 0;
         this.zuiHaoLianShengskin.y = 288;
         this.zuiHaoLianShengskin.width = 187;
         this.zuiHaoLianShengskin.height = 27;
         this.addChild(this.zuiHaoLianShengskin);
         this.zuiHaoLianShengLabelSkin = UIManager.getUISkin("title_bg_2");
         this.zuiHaoLianShengLabelSkin.x = 4;
         this.zuiHaoLianShengLabelSkin.y = 288;
         this.zuiHaoLianShengLabelSkin.width = 63;
         this.zuiHaoLianShengLabelSkin.height = 26;
         this.addChild(this.zuiHaoLianShengLabelSkin);
         this.dengjiLabel = new Label(Globalization.getString("copy.1"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.dengjiLabel.x = 17;
         this.dengjiLabel.y = 52;
         this.addChild(this.dengjiLabel);
         this.nichengLabel = new Label(Globalization.getString("arena.45"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.nichengLabel.x = 17;
         this.nichengLabel.y = 91;
         this.addChild(this.nichengLabel);
         this.wodeshengwangLabel = new Label(Globalization.getString("arena.44"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodeshengwangLabel.x = 6;
         this.wodeshengwangLabel.y = 131;
         this.addChild(this.wodeshengwangLabel);
         this.wodepaimingLabel = new Label(Globalization.getString("arena.39"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodepaimingLabel.x = 6;
         this.wodepaimingLabel.y = 171;
         this.addChild(this.wodepaimingLabel);
         this.wodelianshengLabel = new Label(Globalization.getString("arena.43"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodelianshengLabel.x = 6;
         this.wodelianshengLabel.y = 211;
         this.addChild(this.wodelianshengLabel);
         this.zuihaopaimingLabel = new Label(Globalization.getString("arena.42"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuihaopaimingLabel.x = 6;
         this.zuihaopaimingLabel.y = 251;
         this.addChild(this.zuihaopaimingLabel);
         this.zuidalianshengLabel = new Label(Globalization.getString("Globalization.141"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuidalianshengLabel.x = 6;
         this.zuidalianshengLabel.y = 292;
         this.addChild(this.zuidalianshengLabel);
         this.jingjiPaiHangBang = new TextButton(Globalization.getString("arena.36"),100,TextFormatLib.format_0xFFF600_14px_underLine,[FilterLib.glow_0x272727],268394496,268369920,268407552);
         this.jingjiPaiHangBang.x = 36;
         this.jingjiPaiHangBang.y = 24;
         this.jingjiPaiHangBang;
         this.addChild(this.jingjiPaiHangBang);
         this.jingjiPaiHangBang.addEventListener(MouseEvent.CLICK,this.handleShowTopList);
         this.dengJiValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.dengJiValue.x = 80;
         this.dengJiValue.y = 51;
         this.addChild(this.dengJiValue);
         this.niChengValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.niChengValue.x = 80;
         this.niChengValue.y = 91;
         this.addChild(this.niChengValue);
         this.woDeShengWangValue = new Label(" ",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDeShengWangValue.x = 80;
         this.woDeShengWangValue.y = 131;
         this.addChild(this.woDeShengWangValue);
         this.woDePaiMingValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDePaiMingValue.x = 80;
         this.woDePaiMingValue.y = 172;
         this.addChild(this.woDePaiMingValue);
         this.woDeLianShengValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDeLianShengValue.x = 80;
         this.woDeLianShengValue.y = 210;
         this.addChild(this.woDeLianShengValue);
         this.zuiHaoPaiMingValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuiHaoPaiMingValue.x = 80;
         this.zuiHaoPaiMingValue.y = 250;
         this.addChild(this.zuiHaoPaiMingValue);
         this.zuiDaLianShengValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuiDaLianShengValue.x = 80;
         this.zuiDaLianShengValue.y = 291;
         this.addChild(this.zuiDaLianShengValue);
      }
      
      protected function handleShowTopList(param1:MouseEvent) : void
      {
         var _loc2_:GameArenaProxy = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
         _loc2_.getPositionList();
      }
      
      private function removeUI() : void
      {
      }
      
      public function refresh() : void
      {
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            this.dengJiValue.text = _loc1_.arenaModel.level.toString();
            this.niChengValue.text = _loc1_.arenaModel.name.toString();
            this.woDeShengWangValue.text = MainData.getInstance().userData.prestige_num.toString();
            this.woDePaiMingValue.text = _loc1_.arenaModel.currentPosition.toString();
            this.woDeLianShengValue.text = _loc1_.arenaModel.currentWinTime.toString();
            this.zuiHaoPaiMingValue.text = _loc1_.arenaModel.maxPostion.toString();
            this.zuiDaLianShengValue.text = _loc1_.arenaModel.maxWinTime.toString();
         }
      }
   }
}

