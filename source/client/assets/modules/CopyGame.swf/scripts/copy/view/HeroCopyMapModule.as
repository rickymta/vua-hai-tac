package copy.view
{
   import copy.mediator.HeroCopyMapMediator;
   import copy.proxy.HeroCopyChooserProxy;
   import copy.proxy.HeroCopyInfoProxy;
   import copy.ui.HeroCopyNavigator;
   import copy.view.mc.HeroCopyPassWindow;
   import copy.view.mc.HeroCopyStatePanel;
   import flash.events.Event;
   import game.data.group.HeroDataUtil;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.HeroCopy;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class HeroCopyMapModule extends AbstractCopyMapModule
   {
      
      private var _navigator:HeroCopyNavigator;
      
      private var _heroCopyStatePanel:HeroCopyStatePanel;
      
      private var _passWindow:HeroCopyPassWindow = new HeroCopyPassWindow();
      
      public function HeroCopyMapModule()
      {
         super();
         this.initCopyMainUI();
         AppFacade.instance.registerMediator(new HeroCopyMapMediator(this));
      }
      
      public function get heroCopyStatePanel() : HeroCopyStatePanel
      {
         return this._heroCopyStatePanel;
      }
      
      private function initCopyMainUI() : void
      {
         this._heroCopyStatePanel = new HeroCopyStatePanel();
         addChild(this._heroCopyStatePanel);
      }
      
      override protected function setNavigatorCoordinate() : void
      {
         this._heroCopyStatePanel.x = stage.stageWidth - this._heroCopyStatePanel.width >> 1;
         this.navigator.uibg.x = stage.stageWidth - (1210 - 1045);
         this.navigator.uibg.y = 48;
         this.navigator.backTown_btn.x = stage.stageWidth - (1260 - 1202);
         this.navigator.backTown_btn.y = 20;
         this.navigator.mail_btn.x = stage.stageWidth - (1260 - 1131);
         this.navigator.mail_btn.y = 20;
         this.navigator.y = 0;
      }
      
      override public function get navigator() : Object
      {
         return this._navigator;
      }
      
      override protected function initNavigator() : void
      {
         this._navigator = new HeroCopyNavigator();
         addChild(this._navigator);
      }
      
      override public function get map() : AbstractCopyMap
      {
         return _map = _map || new HeroCopyMap();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.setCopyMainUIData(param1);
      }
      
      private function setCopyMainUIData(param1:Object) : void
      {
         var _loc2_:HeroCopyInfoProxy = Facade.getInstance().retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
         var _loc3_:HeroCopyChooserProxy = Facade.getInstance().retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
         var _loc4_:HeroCopy = _loc2_.copy as HeroCopy;
         this._heroCopyStatePanel.updateData(UrlManager.getHeroCopyFace(_loc4_.face),_loc4_.name,_loc2_.coins);
         var _loc5_:String = HeroDataUtil.indexHeroNameBytid(CopyManager.getHeroCopy(_loc3_.currentHeroCopyID).hidRequired);
         this._heroCopyStatePanel.setTxt(_loc5_);
      }
      
      public function setCoin(param1:int) : void
      {
         this._heroCopyStatePanel.surplusNum.text = param1.toString();
      }
      
      override protected function getCopyPassModel() : AbstractCopyPassModel
      {
         return new HeroCopyPassModel();
      }
      
      override public function showPassPanel(param1:Object) : void
      {
         super.showPassPanel(param1);
      }
      
      override protected function onOnBackTown(param1:Event) : void
      {
         super.onOnBackTown(param1);
         this._heroCopyStatePanel.mouseEnabled = this._heroCopyStatePanel.mouseChildren = true;
      }
      
      override protected function onConfiremed(param1:Event) : void
      {
         super.onConfiremed(param1);
         this._heroCopyStatePanel.mouseEnabled = this._heroCopyStatePanel.mouseChildren = true;
      }
   }
}

