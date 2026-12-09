package copy.mediator
{
   import copy.config.CopyConfig;
   import copy.proxy.HeroCopyChooserProxy;
   import copy.proxy.HeroCopyInfoProxy;
   import copy.view.HeroChooseCopyWindow;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   
   public class HeroCopyChooserMediator extends PirateMediator
   {
      
      public static const NAME:String = "HeroCopyChooserMediator";
      
      private var _ui:HeroChooseCopyWindow;
      
      public function HeroCopyChooserMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as HeroChooseCopyWindow;
         this._ui.showHander = this.showHander;
      }
      
      private function get proxy() : HeroCopyChooserProxy
      {
         return AppFacade.instance.retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
      }
      
      private function get copyInfoProxy() : HeroCopyInfoProxy
      {
         return AppFacade.instance.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
      }
      
      private function showHander(param1:* = null) : void
      {
         viewComponent.visible = false;
         if(param1)
         {
            this.proxy.currentHeroCopyID = param1.heroCopyID;
         }
         checkDataAvialable(this.handleComplete);
         CopyConfig.copyType = CopyConfig.HERO;
         viewComponent.visible = true;
      }
      
      private function handleComplete() : void
      {
         this.proxy.heroName = HeroDataUtil.indexHeroNameBytid(CopyManager.getHeroCopy(this.proxy.currentHeroCopyID).hidRequired);
         this.proxy.copyName = CopyManager.getHeroCopy(this.proxy.currentHeroCopyID).name;
         this._ui.setTxt(this.proxy.copyName,this.proxy.heroName);
         this._ui.enterBtn.addEventListener(MouseEvent.CLICK,this.onClickEnterBtn);
      }
      
      private function onClickEnterBtn(param1:MouseEvent) : void
      {
         this.copyInfoProxy.enterCopy(this.proxy.currentHeroCopyID);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().heroCopyData];
      }
   }
}

