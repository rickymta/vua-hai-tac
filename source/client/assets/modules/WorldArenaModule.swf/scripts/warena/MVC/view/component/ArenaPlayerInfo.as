package warena.MVC.view.component
{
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
   import warena.MVC.model.ArenaMainDataProxy;
   
   public class ArenaPlayerInfo extends UISprite
   {
      
      public var dengjiSkin:UISkin;
      
      public var levelLabel:Label;
      
      public var nichengLabel:Label;
      
      public var wodeshengwangLabel:Label;
      
      public var wodepaimingLabel:Label;
      
      public var wodelianshengLabel:Label;
      
      public var zuihaopaimingLabel:Label;
      
      public var zuidalianshengLabel:Label;
      
      public var jingjiPaiHangBang:TextButton;
      
      public var levelValue:Label;
      
      public var nameValue:Label;
      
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
         var _loc1_:int = 20;
         this.dengjiSkin = UIManager.getUISkin("roleInfoTable");
         this.addChild(this.dengjiSkin);
         this.levelLabel = new Label(Globalization.getString("copy.1"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.levelLabel.x = 17 + 20;
         this.levelLabel.y = 52 - 15 + 10;
         this.addChild(this.levelLabel);
         this.wodeshengwangLabel = new Label(Globalization.getString("arena.44"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodeshengwangLabel.x = this.levelLabel.x;
         this.wodeshengwangLabel.y = this.levelLabel.y + _loc1_;
         this.addChild(this.wodeshengwangLabel);
         this.wodepaimingLabel = new Label(Globalization.getString("worldarena.1"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodepaimingLabel.x = this.wodeshengwangLabel.x;
         this.wodepaimingLabel.y = this.wodeshengwangLabel.y + _loc1_;
         this.addChild(this.wodepaimingLabel);
         this.wodelianshengLabel = new Label(Globalization.getString("worldarena.9"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.wodelianshengLabel.x = this.wodepaimingLabel.x;
         this.wodelianshengLabel.y = this.wodepaimingLabel.y + _loc1_;
         this.addChild(this.wodelianshengLabel);
         this.zuihaopaimingLabel = new Label(Globalization.getString("worldarena.2"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuihaopaimingLabel.x = this.wodelianshengLabel.x;
         this.zuihaopaimingLabel.y = this.wodelianshengLabel.y + _loc1_;
         this.addChild(this.zuihaopaimingLabel);
         this.zuidalianshengLabel = new Label(Globalization.getString("worldarena.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuidalianshengLabel.x = this.zuihaopaimingLabel.x;
         this.zuidalianshengLabel.y = this.zuihaopaimingLabel.y + _loc1_;
         this.addChild(this.zuidalianshengLabel);
         this.levelValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.levelValue.x = 80 + 20 + 10;
         this.levelValue.y = 51 - 15 + 10;
         this.addChild(this.levelValue);
         this.nameValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.nameValue.x = 80 + 45;
         this.nameValue.y = 93 - 90;
         this.addChild(this.nameValue);
         this.woDeShengWangValue = new Label(" ",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDeShengWangValue.x = this.levelValue.x;
         this.woDeShengWangValue.y = this.levelValue.y + _loc1_;
         this.addChild(this.woDeShengWangValue);
         this.woDePaiMingValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDePaiMingValue.x = this.woDeShengWangValue.x;
         this.woDePaiMingValue.y = this.woDeShengWangValue.y + _loc1_;
         this.addChild(this.woDePaiMingValue);
         this.woDeLianShengValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.woDeLianShengValue.x = this.woDePaiMingValue.x;
         this.woDeLianShengValue.y = this.woDePaiMingValue.y + _loc1_;
         this.addChild(this.woDeLianShengValue);
         this.zuiHaoPaiMingValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuiHaoPaiMingValue.x = this.woDeLianShengValue.x;
         this.zuiHaoPaiMingValue.y = this.woDeLianShengValue.y + _loc1_;
         this.addChild(this.zuiHaoPaiMingValue);
         this.zuiDaLianShengValue = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.zuiDaLianShengValue.x = this.zuiHaoPaiMingValue.x;
         this.zuiDaLianShengValue.y = this.zuiHaoPaiMingValue.y + _loc1_;
         this.addChild(this.zuiDaLianShengValue);
      }
      
      private function removeUI() : void
      {
      }
      
      public function refresh() : void
      {
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            this.levelValue.text = _loc1_.arenaModel.level.toString();
            this.nameValue.text = _loc1_.arenaModel.name.toString();
            this.woDeShengWangValue.text = MainData.getInstance().userData.prestige_num.toString();
            this.woDePaiMingValue.text = _loc1_.arenaModel.currentPosition.toString();
            this.woDeLianShengValue.text = _loc1_.arenaModel.currentWinTime.toString();
            this.zuiHaoPaiMingValue.text = _loc1_.arenaModel.maxPostion.toString();
            this.zuiDaLianShengValue.text = _loc1_.arenaModel.maxWinTime.toString();
         }
      }
   }
}

