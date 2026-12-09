package astrolabe.view
{
   import astrolabe.compent.AstrolabeDowerButton;
   import astrolabe.mediator.AstrolabePlateMediator;
   import flash.display.DisplayObject;
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class AstrolabePlate extends UISprite
   {
      
      public var content:AstrolabePlateContent;
      
      public var mainBtn:DisplayObject;
      
      public const dowerBtns:Vector.<AstrolabeDowerButton> = new Vector.<AstrolabeDowerButton>();
      
      public var bg:UISkin;
      
      public function AstrolabePlate()
      {
         super();
         AppFacade.instance.registerMediator(new AstrolabePlateMediator(AstrolabePlateMediator.NAME,this));
         this.isLive = false;
         this.bg = new UISkin(AssetManager.getImgData("AstrolabePan"));
         this.addChild(this.bg);
         this.content = new AstrolabePlateContent();
         this.content.x = -40;
         this.content.y = -30;
         addChild(this.content);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(AstrolabePlateMediator.NAME);
         super.dispose();
      }
   }
}

