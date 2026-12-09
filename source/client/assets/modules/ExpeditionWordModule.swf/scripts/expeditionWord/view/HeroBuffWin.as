package expeditionWord.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroBuffWin extends UISprite
   {
      
      public var buffTxt:Label;
      
      public var buffEffect:Label;
      
      public var costBuffNum:Label;
      
      public var jiachengBtn:Button;
      
      public var buffArr:Array = [];
      
      private var effectMC:MovieClip;
      
      public function HeroBuffWin()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("NewWorldMineBG");
         _loc1_.x = 20;
         _loc1_.y = 30;
         _loc1_.setSize(155,208);
         addChild(_loc1_);
         this.buffTxt = new Label("",TextFormatLib.format_0xFFB932_14px_songti);
         this.buffTxt.x = 80;
         this.buffTxt.y = 35;
         addChild(this.buffTxt);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_4");
         _loc2_.x = 35;
         _loc2_.y = 65;
         _loc2_.setSize(127,106);
         addChild(_loc2_);
         this.buffEffect = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.buffEffect.x = 65;
         this.buffEffect.y = 85;
         addChild(this.buffEffect);
         this.costBuffNum = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.costBuffNum.x = 60;
         this.costBuffNum.y = 130;
         addChild(this.costBuffNum);
         this.effectMC = AssetManager.getMc("gemInlayEffect");
         this.effectMC.stop();
         this.effectMC.x = 80;
         this.effectMC.y = 70;
         this.effectMC.visible = false;
         this.effectMC.mouseEnabled = false;
         this.effectMC.mouseChildren = false;
         addChild(this.effectMC);
         this.effectMC.addEventListener(Event.COMPLETE,this.onCompleteHandler);
         this.jiachengBtn = new Button("",TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.jiachengBtn.x = 56;
         this.jiachengBtn.y = 190;
         addChild(this.jiachengBtn);
      }
      
      private function onCompleteHandler(param1:Event) : void
      {
         this.effectMC.visible = false;
         this.effectMC.stop();
      }
      
      public function setBuffData(param1:int, param2:int, param3:int = 0) : void
      {
         this.buffArr = this.checkXml(param1);
         if(int(this.buffArr[1]) == 1)
         {
            this.buffTxt.text = Globalization.getString("expeditionWorld.37");
            this.buffTxt.textColor = 4713980;
         }
         else
         {
            this.buffTxt.text = Globalization.getString("expeditionWorld.38");
            this.buffTxt.textColor = 16732925;
         }
         if(param2 == 1)
         {
            this.jiachengBtn.enabled = true;
         }
         else
         {
            this.jiachengBtn.enabled = false;
         }
         if(int(this.buffArr[2]) == 99)
         {
            this.buffEffect.text = this.getText(this.buffArr[2]);
            this.buffEffect.x = 60;
         }
         else
         {
            this.buffEffect.htmlText = StringUtil.substitute("{0}:<font color=\'#44ef28\'>+{1}%</font>",this.getText(this.buffArr[2]),this.buffArr[3]);
            this.buffEffect.x = 65;
         }
         this.costBuffNum.text = StringUtil.substitute(Globalization.getString("expeditionWorld.39"),this.buffArr[4]);
         this.jiachengBtn.text = this.getText(this.buffArr[2]);
         if(int(this.buffArr[0]) == param3)
         {
            this.effectMC.visible = true;
            this.effectMC.play();
         }
      }
      
      public function getText(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 2:
               _loc2_ = Globalization.getString("expeditionWorld.40");
               break;
            case 90:
               _loc2_ = Globalization.getString("expeditionWorld.41");
               break;
            case 99:
               _loc2_ = Globalization.getString("expeditionWorld.42");
               break;
            case 100:
               _loc2_ = Globalization.getString("expeditionWorld.43");
               break;
            case 101:
               _loc2_ = Globalization.getString("expeditionWorld.44");
         }
         return _loc2_;
      }
      
      private function checkXml(param1:int) : Array
      {
         var _loc6_:Array = null;
         var _loc2_:XML = XmlManager.strongWorldXml.children()[0];
         var _loc3_:Array = String(_loc2_.@buffEffect).split(",");
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = String(_loc3_[_loc5_]).split("|");
            if(int(_loc6_[0]) == param1)
            {
               _loc4_ = _loc6_;
               break;
            }
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

