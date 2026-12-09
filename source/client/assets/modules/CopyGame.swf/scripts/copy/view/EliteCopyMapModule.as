package copy.view
{
   import copy.mediator.EliteCopyMapMediator;
   import copy.proxy.EliteCopyInfoProxy;
   import copy.ui.EliteCopyNavigator;
   import copy.ui.copyGroup.CopyMainUI;
   import flash.events.Event;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.EliteCopy;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class EliteCopyMapModule extends AbstractCopyMapModule
   {
      
      private var _navigator:EliteCopyNavigator;
      
      private var _copyMainUI:CopyMainUI;
      
      public function EliteCopyMapModule()
      {
         super();
         this.initCopyMainUI();
         AppFacade.instance.registerMediator(new EliteCopyMapMediator(this));
      }
      
      public function get copyMainUI() : CopyMainUI
      {
         return this._copyMainUI;
      }
      
      private function initCopyMainUI() : void
      {
         this._copyMainUI = new CopyMainUI();
         addChild(this._copyMainUI);
      }
      
      override protected function setNavigatorCoordinate() : void
      {
         super.setNavigatorCoordinate();
         this._copyMainUI.x = stage.stageWidth - this._copyMainUI.width >> 1;
      }
      
      override public function get navigator() : Object
      {
         return this._navigator;
      }
      
      override protected function initNavigator() : void
      {
         this._navigator = new EliteCopyNavigator();
         addChild(this._navigator);
      }
      
      override public function get map() : AbstractCopyMap
      {
         return _map = _map || new EliteCopyMap();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.setCopyMainUIData(param1);
      }
      
      private function setCopyMainUIData(param1:Object) : void
      {
         var _loc2_:EliteCopyInfoProxy = Facade.getInstance().retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
         var _loc3_:EliteCopy = _loc2_.copy as EliteCopy;
         this._copyMainUI.updateData(UrlManager.getEliteCopyFlag(_loc3_.flag),_loc3_.name,_loc2_.coins);
      }
      
      public function setCoin(param1:int) : void
      {
         this._copyMainUI.surplusNum.text = param1.toString();
      }
      
      override protected function getCopyPassModel() : AbstractCopyPassModel
      {
         var _loc1_:EliteCopyPassModel = new EliteCopyPassModel();
         _loc1_.setState(0);
         return _loc1_;
      }
      
      override public function showPassPanel(param1:Object) : void
      {
         super.showPassPanel(param1);
         this._copyMainUI.mouseEnabled = this._copyMainUI.mouseChildren = false;
      }
      
      override protected function onOnBackTown(param1:Event) : void
      {
         super.onOnBackTown(param1);
         this._copyMainUI.mouseEnabled = this._copyMainUI.mouseChildren = true;
      }
      
      override protected function onConfiremed(param1:Event) : void
      {
         super.onConfiremed(param1);
         this._copyMainUI.mouseEnabled = this._copyMainUI.mouseChildren = true;
      }
   }
}

