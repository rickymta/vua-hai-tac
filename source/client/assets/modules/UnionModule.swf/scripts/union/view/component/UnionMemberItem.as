package union.view.component
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class UnionMemberItem extends UISprite
   {
      
      private var playerNameTF:Label;
      
      private var lvlTF:Label;
      
      private var contributionTF:Label;
      
      private var contriRankTF:Label;
      
      private var jobTF:Label;
      
      private var stateTF:Label;
      
      private var arenaTF:Label;
      
      public var userID:int;
      
      public var userName:String;
      
      public var job:int;
      
      private var bg:UISkin;
      
      public var isoffLine:Boolean;
      
      public function UnionMemberItem()
      {
         super();
         this.bg = UIManager.getUISkin("select_mask");
         this.bg.width = 500;
         this.bg.height = 19;
         this.bg.visible = false;
         this.addChild(this.bg);
         this.contriRankTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.contriRankTF.x = 0;
         this.contriRankTF.width = 60;
         this.contriRankTF.height = 20;
         addChild(this.contriRankTF);
         this.arenaTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.arenaTF.x = 58;
         this.arenaTF.width = 60;
         this.arenaTF.height = 20;
         addChild(this.arenaTF);
         this.playerNameTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.playerNameTF.x = 120;
         this.playerNameTF.width = 100;
         this.playerNameTF.height = 20;
         addChild(this.playerNameTF);
         this.lvlTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.lvlTF.x = 220;
         this.lvlTF.width = 45;
         this.lvlTF.height = 20;
         addChild(this.lvlTF);
         this.contributionTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.contributionTF.x = 260;
         this.contributionTF.width = 90;
         this.contributionTF.height = 20;
         addChild(this.contributionTF);
         this.jobTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.jobTF.x = 350;
         this.jobTF.width = 60;
         this.jobTF.height = 20;
         addChild(this.jobTF);
         this.stateTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.stateTF.x = 410;
         this.stateTF.width = 90;
         this.stateTF.height = 20;
         addChild(this.stateTF);
         this.buttonMode = true;
         this.mouseChildren = false;
         this.mouseEnabled = true;
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onOutHandler);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onOverHandler);
      }
      
      private function onOutHandler(param1:MouseEvent) : void
      {
         this.bg.visible = false;
      }
      
      private function onOverHandler(param1:MouseEvent) : void
      {
         this.bg.visible = true;
      }
      
      public function setValues(param1:String, param2:String, param3:String, param4:String, param5:String, param6:int, param7:Number, param8:int, param9:int, param10:String, param11:String) : void
      {
         var _loc12_:String = "<font color=\'" + param11 + "\'>{0}</font>";
         this.playerNameTF.htmlText = StringUtil.substitute(_loc12_,param1);
         this.lvlTF.htmlText = param2;
         this.contributionTF.htmlText = param3;
         this.contriRankTF.htmlText = param4;
         this.jobTF.htmlText = param5;
         if(param6 == 1)
         {
            this.stateTF.htmlText = Globalization.zaixian;
         }
         else
         {
            this.stateTF.htmlText = this.getTimeFormat(param7);
         }
         this.arenaTF.htmlText = param10;
         this.userName = param1;
         this.userID = param8;
         this.job = param9;
      }
      
      private function getTimeFormat(param1:Number) : String
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         var _loc4_:Number = _loc2_ - _loc3_.time;
         _loc4_ = _loc4_ / 1000 / (60 * 60 * 24);
         if(_loc4_ >= 7)
         {
            this.isoffLine = true;
         }
         else
         {
            this.isoffLine = false;
         }
         if(_loc4_ < 1)
         {
            return Globalization.lixian;
         }
         if(_loc4_ >= 1 && _loc4_ <= 30)
         {
            return StringUtil.substitute(Globalization.lixiantianshu,Math.floor(_loc4_));
         }
         return Globalization.lixiansanshi;
      }
   }
}

