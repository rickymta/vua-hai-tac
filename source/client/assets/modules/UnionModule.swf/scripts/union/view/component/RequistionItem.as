package union.view.component
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RequistionItem extends UISprite
   {
      
      private var playerNameTF:Label;
      
      private var lvlTF:Label;
      
      private var contributionTF:Label;
      
      private var vipTF:Label;
      
      private var jobTF:Label;
      
      private var placeTF:Label;
      
      private var bgSK:UISkin;
      
      public var userID:int;
      
      public var userName:String;
      
      public function RequistionItem()
      {
         super();
         this.bgSK = UIManager.getUISkin("select_mask");
         this.bgSK.x = -10;
         this.bgSK.width = 625;
         this.bgSK.height = 19;
         this.bgSK.visible = false;
         this.addChild(this.bgSK);
         this.playerNameTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.playerNameTF.x = 0;
         this.playerNameTF.width = 100;
         this.playerNameTF.height = 20;
         addChild(this.playerNameTF);
         this.lvlTF = new Label("99",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.lvlTF.x = 105;
         this.lvlTF.height = 20;
         addChild(this.lvlTF);
         this.contributionTF = new Label("",TextFormatLib.format_verdana_0xFFF5CE_12px_center,[FilterLib.glow_0x272727],false);
         this.contributionTF.x = 220;
         this.contributionTF.height = 20;
         addChild(this.contributionTF);
         var _loc1_:UISkin = UIManager.getUISkin("VIP");
         _loc1_.x = 390;
         this.addChild(_loc1_);
         this.vipTF = new Label("0",TextFormatLib.format_0xFFFCB3_9px,[FilterLib.glow_0xFFBA00_5px],true);
         this.vipTF.x = 419;
         this.vipTF.y = 2;
         this.vipTF.height = 11;
         addChild(this.vipTF);
         this.placeTF = new Label("",TextFormatLib.format_0xfff5ce_12px_center,[FilterLib.glow_0x272727],false);
         this.placeTF.x = 480;
         this.placeTF.width = 130;
         this.placeTF.height = 20;
         addChild(this.placeTF);
         this.buttonMode = true;
         this.mouseChildren = false;
         this.mouseEnabled = true;
         this.addEventListener(MouseEvent.MOUSE_OUT,this.onOutHandler);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.onOverHandler);
      }
      
      private function onOutHandler(param1:MouseEvent) : void
      {
         this.bgSK.visible = false;
      }
      
      private function onOverHandler(param1:MouseEvent) : void
      {
         this.bgSK.visible = true;
      }
      
      public function setValues(param1:String, param2:String, param3:String, param4:String, param5:String, param6:int, param7:Boolean = false) : void
      {
         if(param7)
         {
            this.playerNameTF.htmlText = "<u><font color=\'" + ColorLib.white + "\'>" + param1 + "</font></u>";
            this.vipTF.htmlText = param4;
         }
         else
         {
            this.playerNameTF.htmlText = "<u><font color=\'" + ColorLib.white + "\'>" + param1 + "</font></u>";
            this.vipTF.htmlText = "<font color=\'" + ColorLib.white + "\'>" + param4 + "</font>";
         }
         this.userName = param1;
         this.lvlTF.htmlText = param2;
         this.contributionTF.htmlText = param3;
         this.userID = param6;
         this.placeTF.htmlText = param5;
      }
   }
}

