package warena.MVC.view
{
   import mmo.ui.control.UISprite;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class GameArenaSourceManagerMediator extends Mediator
   {
      
      public static const NAME:String = "SourceManagerMediator";
      
      public var mainLayer:UISprite;
      
      public var config:XML;
      
      public function GameArenaSourceManagerMediator()
      {
         super(NAME);
      }
      
      override public function onRemove() : void
      {
         if(this.mainLayer)
         {
            this.mainLayer.dispose();
            this.mainLayer = null;
         }
         this.config = null;
         super.onRemove();
      }
   }
}

