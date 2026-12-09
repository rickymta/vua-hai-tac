package prize.view.ui.listUnit
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class BoxUI extends UISprite
   {
      
      public static const GLOW:GlowFilter = new GlowFilter(6473724,1,5,8);
      
      public var boxIcon:Icon;
      
      public var boxSwf:MovieClip;
      
      public var iconUrl:String;
      
      public var boxScore:Label;
      
      public var boxStar:UISkin;
      
      public var boxArrow:UISkin;
      
      public var boxId:int;
      
      public function BoxUI(param1:int)
      {
         super();
         this.boxIcon = new Icon();
         switch(param1)
         {
            case 0:
               this.boxSwf = AssetManager.getMc("BronzeBox");
               break;
            case 1:
               this.boxSwf = AssetManager.getMc("SilverBox");
               break;
            case 2:
               this.boxSwf = AssetManager.getMc("GoldBox");
               break;
            case 3:
               this.boxSwf = AssetManager.getMc("PlatinaBox");
         }
         this.boxSwf.gotoAndStop(1);
         this.boxSwf.buttonMode = true;
         this.addChild(this.boxSwf);
         this.boxScore = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,null,true);
         this.boxScore.y = 72;
         this.boxScore.autoSize = "center";
         this.boxScore.width = 65;
         this.addChild(this.boxScore);
         this.boxStar = UIManager.getUISkin("star");
         this.boxStar.x = this.boxScore.width + this.boxScore.x + 4;
         this.boxStar.y = 70;
         this.addChild(this.boxStar);
         this.boxArrow = UIManager.getUISkin("arrow");
         this.boxArrow.x = 76;
         this.boxArrow.y = 5;
         this.addChild(this.boxArrow);
      }
      
      public function resetBox() : void
      {
         this.boxScore.text = "";
         this.boxStar.visible = false;
         this.boxArrow.visible = false;
         this.boxSwf.visible = false;
         this.boxSwf.gotoAndStop(1);
      }
      
      public function setBoxStatus(param1:int, param2:int, param3:Object, param4:Boolean) : void
      {
         this.boxSwf.visible = true;
         this.boxStar.visible = true;
         this.boxArrow.visible = true;
         this.boxScore.text = param2.toString();
         if(param1 < param2)
         {
            this.boxSwf.gotoAndStop(1);
            this.setSwfEvent(1);
         }
         else if(param4)
         {
            this.boxSwf.gotoAndPlay(3);
            this.setSwfEvent(2);
         }
         else
         {
            this.boxSwf.gotoAndStop(2);
            this.setSwfEvent(3);
         }
      }
      
      public function setSwfEvent(param1:int) : void
      {
         switch(param1)
         {
            case 1:
               this.boxSwf.addEventListener(MouseEvent.MOUSE_OVER,this.swfOverHandler);
               this.boxSwf.addEventListener(MouseEvent.MOUSE_OUT,this.swfOutHandler);
               break;
            case 2:
            case 3:
               this.boxSwf.removeEventListener(MouseEvent.MOUSE_OVER,this.swfOverHandler);
               this.boxSwf.removeEventListener(MouseEvent.MOUSE_OUT,this.swfOutHandler);
         }
      }
      
      public function setBoxPos(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.boxSwf.x = -21;
               this.boxSwf.y = -17;
               break;
            case 1:
               this.boxSwf.x = 60;
               this.boxSwf.y = 50;
               break;
            case 2:
               this.boxSwf.x = -30;
               this.boxSwf.y = -35;
               break;
            case 3:
               this.boxSwf.x = 40;
               this.boxSwf.y = 30;
         }
      }
      
      private function swfOverHandler(param1:MouseEvent) : void
      {
         (param1.target as MovieClip).gotoAndPlay(3);
      }
      
      private function swfOutHandler(param1:MouseEvent) : void
      {
         (param1.target as MovieClip).gotoAndStop(1);
      }
   }
}

