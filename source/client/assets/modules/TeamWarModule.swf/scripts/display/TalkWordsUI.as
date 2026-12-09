package display
{
   import control.IInterface.IResueAble;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import util.HTMLForTextField;
   
   public final class TalkWordsUI extends UISprite implements IResueAble
   {
      
      protected var underSkin:UISkin;
      
      protected var label:Label;
      
      public var speaker:String;
      
      public var content:String;
      
      public function TalkWordsUI()
      {
         super();
      }
      
      public function show() : void
      {
         var _loc2_:int = 0;
         if(this.underSkin == null)
         {
            this.underSkin = UIManager.getUISkin("text_bg_9");
            this.underSkin.width = 220;
            this.addChild(this.underSkin);
         }
         if(this.label == null)
         {
            this.label = new Label("",null,[FilterLib.glow_0x272727]);
            this.label.x = 6;
            this.label.y = 4;
            this.label.multiline = true;
            this.addChild(this.label);
         }
         if(this.speaker.length + this.content.length > 16)
         {
            _loc2_ = 16 - this.speaker.length;
            this.content = this.content.substr(0,_loc2_) + "\n" + this.content.substr(_loc2_);
         }
         var _loc1_:String = HTMLForTextField.getFontTag(this.speaker + ":",16759090,13,"宋体") + HTMLForTextField.getFontTag(this.content + "",16772489,13,"宋体");
         this.label.htmlText = _loc1_;
         this.underSkin.height = this.label.y + this.label.height + 5;
         this.underSkin.width = this.label.x + this.label.width + 5;
      }
      
      public function reset() : void
      {
         this.speaker = null;
         this.content = null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.underSkin)
         {
            DisplayHelper.removeFromStage(this.underSkin);
            this.underSkin = null;
         }
         if(this.label)
         {
            DisplayHelper.removeFromStage(this.label);
            this.label = null;
         }
         this.speaker = null;
         this.content = null;
      }
      
      public function get reuseTime() : uint
      {
         return 0;
      }
      
      public function set reuseTime(param1:uint) : void
      {
      }
   }
}

