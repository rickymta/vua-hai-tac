package challenge.mvc.view.ui
{
   import challenge.mvc.proxy.UserFightInfo;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TwoLineSprite extends LineSprite
   {
      
      public static const CHEER_USER:String = "cheerUser";
      
      private var lightSkin:UISkin;
      
      private var fight_mc:Sprite;
      
      private var txt_fight:Label;
      
      private var txt_cheer:Label;
      
      private var flower:UISkin;
      
      private var value_mask:Sprite;
      
      private var btn_cheer:Button;
      
      public function TwoLineSprite(param1:Number, param2:Number, param3:Number, param4:Number, param5:int, param6:String)
      {
         super(param1,param2,param3,param4,param5,param6,UIManager.getUISkin("challeng_bg2"));
         this.lightSkin = UIManager.getUISkin("challenge_light");
         this.lightSkin.visible = false;
         this.lightSkin.y = -1;
         this.lightSkin.x = -1;
         pane.addChild(this.lightSkin);
         this.value_mask = new Sprite();
         this.value_mask.addChild(UIManager.getUISkin("challenge_light"));
         this.value_mask.alpha = 0;
         this.value_mask.y = -1;
         value_sp.addChild(this.value_mask);
         this.flower = UIManager.getUISkin("challenge_flower");
         this.flower.y = 40;
         value_sp.addChild(this.flower);
         this.txt_cheer = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_cheer.y = 42;
         value_sp.addChild(this.txt_cheer);
         this.fight_mc = new Sprite();
         this.fight_mc.visible = false;
         this.fight_mc.y = 77;
         this.fight_mc.addChild(UIManager.getUISkin("text_bg2"));
         this.txt_fight = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_fight.width = 120;
         this.fight_mc.addChild(this.txt_fight);
         value_sp.addChild(this.fight_mc);
      }
      
      private function cheerHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(int(this.name) != 0)
         {
            dispatchEvent(new DataEvent(CHEER_USER,true,false,this.name));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.lightSkin.visible = false;
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.lightSkin.visible = true;
      }
      
      override protected function resizeX() : void
      {
      }
      
      override public function set scaleX(param1:Number) : void
      {
         pane.scaleX = param1;
         if(param1 == -1)
         {
            this.fight_mc.x = txt_value.x = -111;
            this.value_mask.x = -133;
            this.txt_cheer.x = -70;
            this.flower.x = -96;
         }
         else
         {
            txt_value.x = bg.x + 20;
            this.value_mask.x = bg.x;
            this.fight_mc.x = bg.x + 20;
            this.txt_cheer.x = bg.x + 64;
            this.flower.x = bg.x + 40;
         }
         txt_value.width = _contW;
      }
      
      override public function setData(param1:UserFightInfo) : void
      {
         txt_value.text = "";
         this.txt_fight.text = "";
         this.txt_cheer.text = "";
         super.setData(param1);
         var _loc2_:int = int(param1.fightForce[32]);
         txt_value.text = txt_value.text;
         txt_value.y = 22;
         this.flower.visible = true;
         this.txt_cheer.text = param1.cheerNum.toString();
         if(_loc2_ == 0)
         {
            this.fight_mc.visible = false;
         }
         else
         {
            this.txt_fight.text = Globalization.getString("user.73") + _loc2_;
            this.fight_mc.visible = true;
         }
         value_sp.unSetToolTip();
      }
      
      public function clearCheer() : void
      {
         value_sp.removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         value_sp.removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         value_sp.removeEventListener(MouseEvent.CLICK,this.cheerHandler);
         value_sp.mouseEnabled = false;
         this.btn_cheer && this.btn_cheer.parent && removeChild(this.btn_cheer);
         this.btn_cheer && this.btn_cheer.dispose();
         this.btn_cheer = null;
      }
      
      override public function addListener() : void
      {
         value_sp.mouseEnabled = true;
         this.btn_cheer && this.btn_cheer.parent && this.btn_cheer.parent.removeChild(this.btn_cheer);
         this.btn_cheer = this.btn_cheer || new Button(Globalization.getString("challenge.33"),TextFormatLib.format_0xFFB932_12px,58,UIManager.getMultiUISkin("button2"));
         this.btn_cheer.y = 97;
         this.btn_cheer.x = pane.scaleX == 1 ? bg.x + 40 : -95;
         addChild(this.btn_cheer);
         value_sp.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         value_sp.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         value_sp.addEventListener(MouseEvent.CLICK,this.cheerHandler);
         this.btn_cheer.addEventListener(MouseEvent.CLICK,this.cheerHandler);
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.txt_fight.text = "";
         this.txt_cheer.text = "";
         this.fight_mc.visible = false;
         this.flower.visible = false;
         this.clearCheer();
      }
   }
}

