package wanted.view
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RankLabel extends UISprite
   {
      
      public var rankIdLb:Label;
      
      public var rankNameLb:Label;
      
      public var rankValueLb:Label;
      
      private var line:UISkin;
      
      public var tf:TextFormat;
      
      public function RankLabel(param1:TextFormat)
      {
         super();
         this.tf = param1;
         this.line = UIManager.getUISkin("line2");
         this.line.width = 419;
         this.line.x = 10;
         addChild(this.line);
         this.line = UIManager.getUISkin("line");
         this.line.width = 419;
         this.line.x = 10;
         this.line.y = 60;
         addChild(this.line);
         this.init();
      }
      
      private function init() : void
      {
         this.rankIdLb = new Label("",this.tf);
         this.rankIdLb.x = 30;
         this.rankIdLb.y = 20;
         addChild(this.rankIdLb);
         this.rankNameLb = new Label("",this.tf,null,"center");
         this.rankNameLb.x = this.rankIdLb.x + 40;
         this.rankNameLb.y = this.rankIdLb.y;
         this.rankNameLb.width = 130;
         addChild(this.rankNameLb);
         this.rankValueLb = new Label("",this.tf,null,"center");
         this.rankValueLb.x = 200;
         this.rankValueLb.y = this.rankIdLb.y;
         addChild(this.rankValueLb);
      }
      
      public function updateLb(param1:int, param2:Object = null) : void
      {
         this.rankIdLb.text = "" + param1;
         if(param2 != null)
         {
            this.rankNameLb.text = param2.name;
            this.rankValueLb.text = param2.lastintegral;
         }
         else
         {
            this.rankNameLb.text = "";
            this.rankValueLb.text = "";
         }
      }
   }
}

