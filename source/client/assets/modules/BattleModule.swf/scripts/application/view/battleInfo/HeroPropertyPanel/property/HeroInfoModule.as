package application.view.battleInfo.HeroPropertyPanel.property
{
   import application.view.HeroInfoMediator;
   import game.mvc.AppFacade;
   
   public class HeroInfoModule extends HeroInfoWindow
   {
      
      public static const NAME:String = "application.view.battleInfo.HeroPropertyPanel.property.HeroInfoModule";
      
      public function HeroInfoModule(param1:uint = 0)
      {
         super(param1);
         AppFacade.instance.registerMediator(new HeroInfoMediator(this));
      }
      
      override protected function get autoInit() : Boolean
      {
         return false;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(HeroInfoMediator.NAME);
      }
   }
}

