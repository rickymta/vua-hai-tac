package gemSignature.view.mc
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.framework.items.Gem;
   import game.items.framework.templates.Template_Gem;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import gemSignature.manager.GemPrintManager;
   import gemSignature.view.component.PrintInfoPanelMc;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PrintInfoPanel extends UISprite
   {
      
      private var _infoPanelMc:PrintInfoPanelMc;
      
      public function PrintInfoPanel()
      {
         super();
         this._infoPanelMc = new PrintInfoPanelMc();
         this.addChild(this._infoPanelMc);
         this._infoPanelMc.printBtn.addEventListener(MouseEvent.CLICK,this.onPrintClick);
      }
      
      private function onPrintClick(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.dispatchEvent(new Event(GemPrintManager.START_PRINT));
         }
      }
      
      public function setPrintData(param1:Gem) : void
      {
         this._infoPanelMc.curItem.setGemData(param1);
         this._infoPanelMc.nextItem.setGemData(param1,true);
         this._infoPanelMc.curProperty.setPropertyValue(param1);
         this._infoPanelMc.nextProperty.setPropertyValue(param1,true);
         var _loc2_:int = GemPrintManager.getCurPrintMaxLv(param1.template as Template_Gem);
         var _loc3_:String = MessageReceive.getItemColorName(param1.template.id);
         if(param1.printLv >= _loc2_)
         {
            this._infoPanelMc.maxLv.htmlText = StringUtil.substitute(Globalization.getString("gemSignature.12"),_loc3_);
         }
         else
         {
            this._infoPanelMc.maxLv.htmlText = StringUtil.substitute(Globalization.getString("gemSignature.9"),_loc3_,_loc2_);
         }
         this._infoPanelMc.updateCost(param1);
      }
      
      public function updateSignNum(param1:int) : void
      {
         this._infoPanelMc.updateSignStone(param1);
      }
      
      public function resetData() : void
      {
         this._infoPanelMc.curItem.clearData();
         this._infoPanelMc.nextItem.clearData();
         this._infoPanelMc.curProperty.clearProperty();
         this._infoPanelMc.nextProperty.clearProperty();
         this._infoPanelMc.updateCost(null);
      }
   }
}

