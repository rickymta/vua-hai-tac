package view
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   
   public class GenosiderPanel extends UISprite
   {
      
      private var _petListContainer:UISprite;
      
      private var _pageBtn:PageNavigator;
      
      public var genosiderInfoWin:GenosiderInfoWin;
      
      private var _curPage:int = 1;
      
      private var monstArr:Array = [];
      
      private var dataObj:Object;
      
      public function GenosiderPanel()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,400);
         addChild(_loc1_);
         this._petListContainer = new UISprite();
         addChild(this._petListContainer);
         this.genosiderInfoWin = new GenosiderInfoWin();
         this.genosiderInfoWin.x = 165;
         addChild(this.genosiderInfoWin);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 25;
         this._pageBtn.y = 370;
         addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         var _loc2_:XMLList = XmlManager.mounts_Reward.children();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length())
         {
            this.monstArr.push(_loc2_[_loc3_]);
            _loc3_++;
         }
         this.monstArr.push(null);
         this.updateListData(this.monstArr);
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this.monstArr);
      }
      
      public function setGenosiderData(param1:Object) : void
      {
         this.dataObj = param1;
         this.genosiderInfoWin.setInfoData(this.monstArr[0],param1);
      }
      
      public function setDataUpdate(param1:Object) : void
      {
         this.dataObj[int(param1)] = param1;
         this.genosiderInfoWin.setInfoData(this.monstArr[int(param1) - 1],this.dataObj);
      }
      
      public function updateListData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc6_:GenosiderItem = null;
         while(this._petListContainer.numChildren > 0)
         {
            this._petListContainer.removeChildAt(0);
         }
         var _loc3_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc4_:int = Math.ceil(_loc3_ / 8);
         this._pageBtn.init(this._curPage,Math.ceil(_loc3_ / 8));
         var _loc5_:int = this._curPage < _loc4_ ? int(this._curPage * 8) : _loc3_;
         _loc2_ = (this._curPage - 1) * 8;
         while(_loc2_ < _loc5_)
         {
            _loc6_ = new GenosiderItem();
            _loc6_.x = 10;
            _loc6_.y = 38 * _loc2_ + 15;
            _loc6_.setData(param1[_loc2_]);
            _loc6_.addEventListener(MouseEvent.CLICK,this.itemHander);
            addChild(_loc6_);
            _loc2_++;
         }
      }
      
      private function itemHander(param1:MouseEvent) : void
      {
         var _loc2_:GenosiderItem = param1.currentTarget as GenosiderItem;
         if(_loc2_.xmlInfo)
         {
            this.genosiderInfoWin.setInfoData(param1.currentTarget.xmlInfo,this.dataObj);
         }
         else
         {
            this.genosiderInfoWin.setInfoData(null,this.dataObj);
         }
      }
   }
}

