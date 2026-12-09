package gemExplore.view.ui
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.framework.interfaces.IGemInterface;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SixGemExchangeUI extends GemExchangeBottomBase
   {
      
      private var _allGemExchange:Button;
      
      public var fuseGemArr:Array = [];
      
      public function SixGemExchangeUI()
      {
         super();
         this._allGemExchange = new Button(Globalization.getString("gem.33"),TextFormatLib.format_0xFFED89_12px,120,UIManager.getMultiUISkin("button3"));
         this._allGemExchange.setTextOffset(0,-2);
         this._allGemExchange.x = 62;
         this._allGemExchange.y = 105;
         this._allGemExchange.visible = false;
         this.addChild(this._allGemExchange);
         this._allGemExchange.addEventListener(MouseEvent.CLICK,this.exchangeExpHandler);
      }
      
      private function exchangeExpHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            this.fuseGemArr = [];
            _loc2_ = this.getGemFromUserBag();
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(Gem(_loc2_[_loc3_]).exp == 0 && Gem(_loc2_[_loc3_]).quality == 6)
               {
                  this.fuseGemArr.push(Gem(_loc2_[_loc3_]));
               }
               _loc3_++;
            }
            if(this.fuseGemArr.length > 0)
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("gem.30"),this.fuseGemArr.length),this.okFunction,null,0,true);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("gem.31"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
      }
      
      private function getGemFromUserBag() : Array
      {
         var condition:Function = null;
         condition = function(param1:Item):Boolean
         {
            return param1.template is IGemInterface;
         };
         return MainData.getInstance().bagData.userBag.getItemsByCondition(condition).sortOn("item_id",Array.NUMERIC);
      }
      
      private function okFunction() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GEM_EXCHANGEALL,{
            "srcItemIds":Gem(this.fuseGemArr[0]).item_id,
            "targetTempId":int("42005"),
            "num":this.fuseGemArr.length,
            "flag":true
         });
      }
      
      override public function setDefaultUI() : void
      {
         desc1.text = Globalization.getString("explore.32");
         desc2.text = Globalization.getString("explore.33");
         desc2.y = desc1.y + desc1.height + 3;
         this._allGemExchange.visible = false;
         equal.x = 148;
      }
      
      override public function updateData() : void
      {
         if(targetGem.tempId == 42005)
         {
            this._allGemExchange.visible = true;
         }
         else
         {
            this._allGemExchange.visible = false;
         }
      }
   }
}

