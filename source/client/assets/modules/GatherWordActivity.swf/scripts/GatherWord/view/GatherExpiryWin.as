package GatherWord.view
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class GatherExpiryWin extends UISprite
   {
      
      public static const GATHEREXPIRYWIN:String = "GATHEREXPIRYWIN";
      
      public static const lineNum:int = 5;
      
      public static const rowNum:int = 1;
      
      public var sp:UISprite;
      
      private var btn_page:PageNavigator;
      
      private var data:Array = [];
      
      public function GatherExpiryWin()
      {
         super();
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.btn_page = new PageNavigator();
         this.btn_page.init(1,1);
         this.btn_page.x = 200;
         this.btn_page.y = 365;
         this.btn_page.visible = true;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc4_:uint;
         var _loc5_:int;
         var xml:XML;
         var item:GatherWordItem;
         var i:*;
         this.sp.clearAllChild(this.sp);
         _loc4_ = (param1.currentPage - 1) * rowNum * lineNum;
         _loc5_ = param1.currentPage * rowNum * lineNum;
         _loc5_ = _loc5_ >= this.data.length ? int(this.data.length) : _loc5_;
         xml = null;
         item = null;
         i = 0;
         while(_loc4_ < _loc5_)
         {
            xml = XmlManager.collectionRewardsXml.elements().(@Id == data[_loc4_])[0];
            item = new GatherWordItem();
            item.y = 70 * i;
            item.setData(xml);
            item.addEventListener(GatherWordItem.CONVERT_ITEM,this.itemHnadler);
            this.sp.addChild(item);
            _loc4_++;
            i++;
         }
      }
      
      public function updateData(param1:String, param2:int) : void
      {
         var _loc3_:String = param1;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         this.data = _loc3_.split("|");
         this.btn_page.currentPage = param2;
         this.btn_page.totalPage = Math.ceil(this.data.length / (rowNum * lineNum));
         this.changePageHandler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,param2));
      }
      
      public function getCurrentPage() : int
      {
         return this.btn_page.currentPage;
      }
      
      private function itemHnadler(param1:DataEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc2_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GATHERWORDACTIVITY,param1.data);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("AttackTeamGroupUpMoudle.5"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
   }
}

