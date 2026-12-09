package activity.view.mc.GuildDefend
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.WindowModel;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GuildDefendAutoJoin extends WindowModel
   {
      
      public static const NAME:String = "activity.view.mc.GuildDefend.GuildDefendAutoJoin";
      
      private var check1:CheckBox;
      
      public var isCanClick:Boolean;
      
      private var lab4:Label;
      
      public var sp:UISprite;
      
      private var _canSetAuto:Boolean;
      
      private var config:int;
      
      private var isSet:Boolean = false;
      
      public function GuildDefendAutoJoin()
      {
         super();
         this.isLive = true;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_black");
         _loc1_.width = 200;
         _loc1_.height = 250 - 25;
         this.addChild(_loc1_);
         this.check1 = new CheckBox("");
         this.check1.x = 45;
         this.check1.y = 15;
         this.check1.addEventListener(ButtonEvent.Button_Update,this.onMouseClickHandler);
         this.addChild(this.check1);
         var _loc2_:Label = new Label(Globalization.zidongcanyu,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 80;
         _loc2_.y = 13;
         this.addChild(_loc2_);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc3_.leading = 3.5;
         var _loc4_:Label = new Label("",_loc3_,[FilterLib.glow_0x272727],false);
         _loc3_.leading = 0;
         _loc4_.x = 13;
         _loc4_.y = 95 - 45;
         _loc4_.width = 176;
         _loc4_.height = 130;
         _loc4_.wordWrap = true;
         var _loc5_:UISkin = UIManager.getUISkin("split_line2");
         _loc5_.x = 8;
         _loc5_.y = 85 - 45;
         _loc5_.width = 180;
         this.addChild(_loc5_);
         _loc4_.htmlText = Globalization.getString("guildDefendActivity.3");
         this.addChild(_loc4_);
         var _loc6_:Button = new Button(Globalization.queding,null,60);
         _loc6_.x = 20;
         _loc6_.y = 205 - 25;
         _loc6_.addEventListener(MouseEvent.CLICK,this.onOkHandler);
         this.addChild(_loc6_);
         var _loc7_:Button = new Button(Globalization.quxiao,null,60);
         _loc7_.x = 120;
         _loc7_.y = 205 - 25;
         this.addChild(_loc7_);
         _loc7_.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
      }
      
      private function onMouseClickHandler(param1:Event) : void
      {
         if(param1.target == this.check1)
         {
            if(!this.check1.isCheck)
            {
            }
         }
      }
      
      private function okFun() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_INIT,{
            "openWin":false,
            "setAuto":true
         });
         this.close();
      }
      
      private function reSetokFun() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_DEFEND_INIT,{
            "openWin":false,
            "setAuto":true
         });
         this.close();
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function onOkHandler(param1:MouseEvent) : void
      {
         if(!this.isSet && Boolean(this.check1.isCheck))
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("activity.5")),this.okFun,null,0,true);
            return;
         }
         if(!this.check1.isCheck && !this.isSet)
         {
            this.close();
         }
         else if(this.check1.isCheck == this.isSet == true)
         {
            this.close();
         }
         else
         {
            PopUpCenter.confirmWin(Globalization.getString("activity.21"),this.reSetokFun,null,0,true);
         }
      }
      
      public function setBossBot(param1:int) : void
      {
         this.config = param1;
         if(this.config == 1)
         {
            this.isSet = true;
            this.check1.isCheck = true;
         }
         else
         {
            this.isSet = false;
            this.check1.isCheck = false;
         }
      }
      
      public function set canSetAuto(param1:Boolean) : void
      {
         this._canSetAuto = param1;
         if(this._canSetAuto)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_SET_GUILD_DEFEND_AUTO,{"setAuto":int(this.check1.isCheck)});
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildDefendActivity.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            this.close();
         }
      }
   }
}

