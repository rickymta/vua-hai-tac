package game.modules.user.view.soulTransfer
{
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigatorEnhance;
   
   public class ManlyTwoTransferCompUI extends UISprite
   {
      
      public var mainBack:UISkin;
      
      private var _heroList:UIBox;
      
      private var _btn_page:PageNavigatorEnhance;
      
      private var _herosData:Array;
      
      private var PAGENUM:uint = 8;
      
      private var manlyHeroObj:Object;
      
      private var manlyModleIdArr:Array = [];
      
      private var manlyHeroArr:Array = [];
      
      private var taverModleIdArr:Array = [];
      
      private var tavernHeroArr:Array = [];
      
      private var afterTransferIdArr:Array = [];
      
      public function ManlyTwoTransferCompUI()
      {
         super();
         this.mainBack = UIManager.getUISkin("AdvHeroBg");
         this.mainBack.x = -5;
         this.mainBack.y = 11;
         this.addChild(this.mainBack);
         this._heroList = addChild(new UIBox()) as UIBox;
         this._heroList.lineMaxChildrenNumber = 4;
         this._heroList.rowMaxChildrenNumber = 2;
         this._heroList.leftSpace = 9;
         this._heroList.topSpace = 0;
         this._heroList.rowSpace = 35;
         this._heroList.x = 27;
         this._heroList.y = 26;
         this._btn_page = addChild(new PageNavigatorEnhance()) as PageNavigatorEnhance;
         this._btn_page.x = 300;
         this._btn_page.y = 410;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.manlyHeroArr = [];
         this.taverModleIdArr = [];
         this.manlyModleIdArr = [];
         this.tavernHeroArr = [];
         this.getHeroHid();
         this.gettraveHeroArr();
         this.initArrData();
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._herosData);
      }
      
      public function setData(param1:Array) : void
      {
         this._herosData = param1;
         this._btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc6_:ManlyTwoHeroListItem = null;
         var _loc7_:Object = null;
         this._heroList.dispose();
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_] != null)
            {
               _loc6_ = new ManlyTwoHeroListItem();
               _loc7_ = new Object();
               _loc7_ = this.heroObj(int(param1[_loc3_]));
               _loc6_.refresh(_loc7_);
               _loc6_.curData = _loc7_;
               this._heroList.addChild(_loc6_);
            }
            _loc3_++;
         }
      }
      
      private function heroObj(param1:int) : Object
      {
         var tt:int = 0;
         var node:XML = null;
         var indexId:int = param1;
         tt = int(MainData.getInstance().manlyData.twoManlyHeroArr[indexId]);
         node = XmlManager.manlyHeroXML.children().(@needHeroTid == tt)[0];
         this.manlyHeroObj = new Object();
         this.manlyHeroObj.needHeroTid = uint(node.@needHeroTid);
         this.manlyHeroObj.needHeroRebirth = uint(node.@needHeroRebirth);
         this.manlyHeroObj.transfered = this.transferedB(tt);
         this.manlyHeroObj.afterTransferTid = uint(node.@afterTransferTid);
         this.manlyHeroObj.needHeroLevel = uint(node.@needHeroLevel);
         this.manlyHeroObj.needHeroPreciouseLevel = uint(node.@needHeroPreciouseLevel);
         this.manlyHeroObj.needDomineerlevel = uint(node.@needDomineerlevel);
         this.manlyHeroObj.costBely = uint(node.@costBely);
         this.manlyHeroObj.costYueLi = uint(node.@costYueLi);
         return this.manlyHeroObj;
      }
      
      private function transferedB(param1:int) : Boolean
      {
         var reB:Boolean = false;
         var curModuleId:int = 0;
         var tn:int = 0;
         var tt:int = 0;
         var curAfterId:int = 0;
         var indexId:int = param1;
         reB = false;
         curModuleId = int(XmlManager.manlyHeroXML.children().(@needHeroTid == indexId).attribute("modelId"));
         tn = this.manlyModleIdArr.indexOf(curModuleId);
         tt = this.taverModleIdArr.indexOf(curModuleId);
         if(tn != -1)
         {
            curAfterId = int(this.manlyHeroArr[tn]);
         }
         if(tt != -1)
         {
            curAfterId = int(this.tavernHeroArr[tt]);
         }
         if(this.afterTransferIdArr.indexOf(curAfterId) != -1)
         {
            reB = true;
         }
         else
         {
            reB = false;
         }
         return reB;
      }
      
      private function getHeroHid() : void
      {
         var curHtid:int = 0;
         var heroModuleId:int = 0;
         var len:int = int(MainData.getInstance().groupData.heroListWithoutRoleHero.length);
         var arr:Array = MainData.getInstance().groupData.heroListWithoutRoleHero;
         var i:int = 0;
         while(i < len)
         {
            curHtid = int(arr[i].htid);
            heroModuleId = int(XmlManager.heroTemplete.children().(@htid == curHtid).attribute("modelId"));
            this.manlyHeroArr.push(arr[i].htid);
            this.manlyModleIdArr.push(heroModuleId);
            i++;
         }
      }
      
      private function gettraveHeroArr() : void
      {
         var curHtid:int = 0;
         var heroModuleId:int = 0;
         var len:int = int(MainData.getInstance().tavernData.recruitHerosList.length);
         var arr:Array = MainData.getInstance().tavernData.recruitHerosList;
         var hIdArr:Array = [];
         var i:int = 0;
         while(i < len)
         {
            curHtid = int(arr[i].htid);
            heroModuleId = int(XmlManager.heroTemplete.children().(@htid == curHtid).attribute("modelId"));
            this.tavernHeroArr.push(arr[i].htid);
            this.taverModleIdArr.push(heroModuleId);
            i++;
         }
      }
      
      private function initArrData() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = XmlManager.manlyHeroXML.children().length();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = int(XmlManager.manlyHeroXML.children()[_loc2_].attribute("afterTransferTid"));
            _loc4_ = int(XmlManager.manlyHeroXML.children()[_loc2_].attribute("canupgrade"));
            if(_loc4_ == 1)
            {
               this.afterTransferIdArr.push(_loc3_);
            }
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

