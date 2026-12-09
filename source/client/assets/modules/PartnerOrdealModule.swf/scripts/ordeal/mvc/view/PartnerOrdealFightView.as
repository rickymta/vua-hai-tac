package ordeal.mvc.view
{
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import ordeal.mvc.data.TrialLevelData;
   import ordeal.mvc.module.PertnerOrdealFightMediator;
   import ordeal.mvc.view.ui.formation.HeroListSprite;
   import ordeal.mvc.view.ui.formation.PertnerOrdealBattleWindow;
   
   public class PartnerOrdealFightView extends PopUpWindow
   {
      
      public static const NAME:String = "ordeal.mvc.view.PartnerOrdealFightView";
      
      private var _formationView:PertnerOrdealBattleWindow;
      
      private var _heroListSprite:HeroListSprite;
      
      public function PartnerOrdealFightView()
      {
         super(660,410,UIManager.getUISkin("expeditionWin"));
         setTitleImageData(UIManager.getUISkin("title_monster").bitmapData);
         this.closeBtn.alpha = 0;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._formationView = new PertnerOrdealBattleWindow();
         this.addChild(this._formationView);
         this._formationView.y = 30;
         this._heroListSprite = new HeroListSprite();
         this.addChild(this._heroListSprite);
         this._heroListSprite.x = -140;
         this._heroListSprite.y = 22;
         this.initMediator();
      }
      
      public function setData(param1:Object) : void
      {
         this._heroListSprite.setData(MainData.getInstance().groupData.heroListWithoutRoleHero);
         this._formationView.setData(param1);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new PertnerOrdealFightMediator(this));
      }
      
      private function removeMediator() : void
      {
         AppFacade.instance.removeMediator(PertnerOrdealFightMediator.NAME);
      }
      
      override public function dispose() : void
      {
         this.removeMediator();
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 660 - 145;
      }
      
      override public function get height() : Number
      {
         return 410;
      }
      
      public function get formationView() : PertnerOrdealBattleWindow
      {
         return this._formationView;
      }
      
      public function get heroListSprite() : HeroListSprite
      {
         return this._heroListSprite;
      }
      
      public function setState(param1:Object) : void
      {
         var _loc2_:TrialLevelData = param1 as TrialLevelData;
         this.formationView.setState(_loc2_.monsters);
      }
   }
}

