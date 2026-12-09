package mvc.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mx.resources.ResourceManager;
   
   public class ConvertMc extends UISprite
   {
      
      public var submitBtn:Button;
      
      private var blueTxt:Label;
      
      private var purpleTxt:Label;
      
      private var rateTxt:Label;
      
      public var inputTxt:TextInput;
      
      private var _rate:int;
      
      private var _blueSoul:int;
      
      private var _purpleSoul:int;
      
      private var consumeBlueText:TextInput;
      
      public var blue_MC:MovieClip;
      
      public var purple_MC:MovieClip;
      
      public function ConvertMc()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("soul_bj_panel");
         _loc1_.x = 2;
         _loc1_.y = -5;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_14");
         _loc2_.x = 64;
         _loc2_.y = 15;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_14");
         _loc3_.x = 64;
         _loc3_.y = 65;
         addChild(_loc3_);
         this.blue_MC = AssetManager.getMc("Blue_MC");
         this.blue_MC.x = 54;
         this.blue_MC.y = 34;
         addChild(this.blue_MC);
         this.purple_MC = AssetManager.getMc("Purple_MC");
         this.purple_MC.x = 54;
         this.purple_MC.y = 84;
         addChild(this.purple_MC);
         this.submitBtn = new Button(ResourceManager.getInstance().getString("Globalization","ConvertW.5"),null,75,UIManager.getMultiUISkin("button_big"));
         this.submitBtn.x = 176;
         this.submitBtn.y = 264;
         addChild(this.submitBtn);
         var _loc4_:UISkin = UIManager.getUISkin("train_bg");
         _loc4_.x = 243;
         _loc4_.y = 30;
         _loc4_.width = 152;
         _loc4_.height = 67;
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("train_bg");
         _loc5_.x = 74;
         _loc5_.y = 150;
         _loc5_.width = 272;
         _loc5_.height = 30;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("train_bg");
         _loc6_.x = 74;
         _loc6_.y = 195;
         _loc6_.width = 272;
         _loc6_.height = 30;
         addChild(_loc6_);
         this.blueTxt = new Label("5000",TextFormatLib.format_0xE0FFFE_24px,[FilterLib.glow_0x00A8FF]);
         this.blueTxt.x = 95;
         this.blueTxt.y = 17;
         addChild(this.blueTxt);
         this.purpleTxt = new Label("5000",TextFormatLib.format_0xFDE0FF_24px,[FilterLib.glow_0xE000A9]);
         this.purpleTxt.x = 95;
         this.purpleTxt.y = 67;
         addChild(this.purpleTxt);
         var _loc7_:Label = new Label(ResourceManager.getInstance().getString("Globalization","ConvertW.12"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc7_.x = 290;
         _loc7_.y = 38;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("blueSoul");
         _loc8_.x = 267;
         _loc8_.y = 63;
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("purpleSoul");
         _loc9_.x = 340;
         _loc9_.y = 63;
         addChild(_loc9_);
         var _loc10_:Label = new Label("1",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc10_.x = 370;
         _loc10_.y = 65;
         addChild(_loc10_);
         this.rateTxt = new Label("100 =",TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         this.rateTxt.x = 294;
         this.rateTxt.y = 65;
         addChild(this.rateTxt);
         var _loc11_:Label = new Label(ResourceManager.getInstance().getString("Globalization","ConvertW.17"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc11_.x = 123;
         _loc11_.y = 157;
         addChild(_loc11_);
         var _loc12_:Label = new Label(ResourceManager.getInstance().getString("Globalization","ConvertW.18"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc12_.x = 123;
         _loc12_.y = 200;
         addChild(_loc12_);
         this.inputTxt = new TextInput("1",110,TextFormatLib.format_0xFFB932_14px_center);
         this.inputTxt.x = 189;
         this.inputTxt.y = 155;
         this.inputTxt.restrict = "0-9";
         this.inputTxt.addEventListener(Event.CHANGE,this.onInputHandler);
         addChild(this.inputTxt);
         this.consumeBlueText = new TextInput("100",110,TextFormatLib.format_0xFFB932_14px_center);
         this.consumeBlueText.x = 189;
         this.consumeBlueText.y = 200;
         this.consumeBlueText.enabled = false;
         addChild(this.consumeBlueText);
      }
      
      public function setConvertValue(param1:int, param2:int, param3:int) : void
      {
         this._rate = param1;
         this._blueSoul = param2;
         this._purpleSoul = param3;
         this.rateTxt.text = param1 + " =";
         this.blueTxt.text = "" + param2;
         this.purpleTxt.text = "" + param3;
         this.inputTxt.text = "" + Math.floor(this._blueSoul / this._rate);
         this.consumeBlueText.text = "" + Math.floor(this._blueSoul / this._rate) * this._rate;
         if(Math.floor(this._blueSoul / this._rate) == 0)
         {
            this.submitBtn.enabled = false;
            this.inputTxt.text = "1";
            this.consumeBlueText.text = "" + 1 * this._rate;
         }
         else
         {
            this.submitBtn.enabled = true;
         }
      }
      
      private function onInputHandler(param1:Event) : void
      {
         var _loc2_:int = int(this.inputTxt.text);
         if(_loc2_ != 0)
         {
            if(_loc2_ * this._rate > this._blueSoul)
            {
               this.inputTxt.text = "" + Math.floor(this._blueSoul / this._rate);
               this.consumeBlueText.text = "" + Math.floor(this._blueSoul / this._rate) * this._rate;
            }
            else
            {
               this.consumeBlueText.text = "" + _loc2_ * this._rate;
            }
         }
         else
         {
            this.inputTxt.text = "1";
            this.consumeBlueText.text = "" + 1 * this._rate;
         }
      }
   }
}

