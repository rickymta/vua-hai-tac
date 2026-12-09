package mmo.ui.control.infoMC
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class MoneyInfo extends UISprite
   {
      
      private var skinUI:UISkin;
      
      private var label:Label;
      
      private var txt:Label;
      
      public function MoneyInfo(param1:String = "", param2:TextFormat = null, param3:Array = null, param4:String = "", param5:TextFormat = null, param6:Array = null, param7:int = 120, param8:UISkin = null)
      {
         super();
         this.skinUI = param8 ? param8 : UIManager.getUISkin("label_money");
         this.skinUI.setSize(param7,this.skinUI.height);
         addChild(this.skinUI);
         this.label = new Label(param1,param2,param3,false);
         this.label.x = 2;
         this.label.y = 1;
         this.label.width = 35;
         this.label.height = 20;
         addChild(this.label);
         this.txt = new Label(param4,param5,param6,false);
         this.txt.x = 35;
         this.txt.y = 1;
         this.txt.width = param7 - 35;
         this.txt.height = 20;
         addChild(this.txt);
      }
      
      public function setLabel(param1:String) : void
      {
         this.label.text = param1;
      }
      
      public function setTxt(param1:String) : void
      {
         this.txt.text = param1;
      }
   }
}

