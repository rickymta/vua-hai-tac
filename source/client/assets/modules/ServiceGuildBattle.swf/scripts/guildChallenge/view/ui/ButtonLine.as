package guildChallenge.view.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import guildChallenge.proxy.GuildFightInfo;
   import mmo.ui.control.button.Button;
   
   public class ButtonLine extends Line
   {
      
      public static const CHEER_Guild:String = "cheerGuild";
      
      public static const LOOK_Guild_FIGHTINFO:String = "lookGuildFightInfo";
      
      private var btn_cheer:Button;
      
      private var btn_see:Button;
      
      public var rank:int;
      
      public function ButtonLine(param1:Number, param2:Number, param3:int, param4:String, param5:int, param6:Boolean = false)
      {
         this.rank = param5;
         super(param1,param2,param3,param4,param6);
         this.btn_cheer = new Button("",null,24,UIManager.getMultiUISkin("btnThrowFlower"));
         this.btn_cheer.visible = false;
         this.btn_cheer.x = 7;
         this.btn_cheer.y = 4;
         addChild(this.btn_cheer);
         this.btn_see = new Button("",null,24,UIManager.getMultiUISkin("btn_serviceWar_see"));
         this.btn_see.enabled = false;
         this.btn_see.visible = false;
         addChild(this.btn_see);
         line.x = this.btn_see.width / 2 + 5;
         line.y = line.scaleY == -1 ? super.height + this.btn_see.height / 2 - 5 : (this.btn_see.height - super.height) / 2;
         this.btn_cheer.addEventListener(MouseEvent.CLICK,this.cheerHandler);
         this.btn_see.addEventListener(MouseEvent.CLICK,this.seeHandler);
      }
      
      override public function updateState(param1:int) : void
      {
         super.updateState(param1);
         if(!this.btn_see)
         {
            return;
         }
         line.x = this.btn_see.width / 2 + 5;
         line.y = line.scaleY == -1 ? super.height + this.btn_see.height / 2 - 5 : (this.btn_see.height - super.height) / 2;
      }
      
      private function cheerHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new Event(CHEER_Guild,true));
      }
      
      override public function set scaleX(param1:Number) : void
      {
         pane.scaleX = param1;
         this.btn_see.x = param1 > 0 ? 0 : -36;
         this.btn_cheer.x = param1 > 0 ? 7 : -32;
      }
      
      override public function setData(param1:GuildFightInfo) : void
      {
         super.setData(param1);
      }
      
      public function setSeeState(param1:Boolean) : void
      {
         this.btn_see.visible = param1;
         this.btn_see.enabled = param1;
      }
      
      public function setCheer(param1:Boolean) : void
      {
         this.btn_cheer.visible = param1;
         this.btn_cheer.enabled = param1;
      }
      
      override public function addListener() : void
      {
      }
      
      private function seeHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.dispatchEvent(new Event(LOOK_Guild_FIGHTINFO,true));
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.setCheer(false);
         this.setSeeState(false);
      }
      
      override public function get height() : Number
      {
         return this.btn_see.height;
      }
   }
}

