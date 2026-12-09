package game.modules.guildClub.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModulePart;
   import mmo.ui.control.button.ImgButton;
   
   public class FeastTips extends ModulePart
   {
      
      public var btnFeast:ImgButton;
      
      public function FeastTips()
      {
         super();
         this.isLive = false;
         this.btnFeast = new ImgButton(UIManager.getMultiUISkin("btnFeast"));
         addChild(this.btnFeast);
         AppFacade.instance.registerMediator(new FeastTipsMediator(null,this));
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.y = 110;
         this.x = 40;
         this.parent;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(FeastTipsMediator.NAME);
         super.dispose();
      }
   }
}

