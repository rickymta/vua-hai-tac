package astrolabe.view
{
   import astrolabe.mediator.AstrolabePlateContentMediator;
   import flash.utils.Dictionary;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   
   public class AstrolabePlateContent extends UISprite
   {
      
      public static const BASIC:String = "AstrolabePlateContent.BASIC";
      
      public static const DOWER:String = "AstrolabePlateContent.DOWER";
      
      public static const STEPSIZE:int = 10;
      
      public var astrolabePlateXML:XML;
      
      public var astrolabePlateType:String;
      
      public var bigMianStar:BigMianStar;
      
      public var mianStars:Dictionary;
      
      public var dowerStars:Dictionary;
      
      public function AstrolabePlateContent()
      {
         super();
         this.isLive = false;
         this.mianStars = new Dictionary();
         this.dowerStars = new Dictionary();
         this.bigMianStar = new BigMianStar();
         this.bigMianStar.x = 226;
         this.bigMianStar.y = 208;
         this.bigMianStar.visible = false;
         this.addChild(this.bigMianStar);
         AppFacade.instance.registerMediator(new AstrolabePlateContentMediator(AstrolabePlateContentMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(AstrolabePlateContentMediator.NAME);
         super.dispose();
      }
   }
}

