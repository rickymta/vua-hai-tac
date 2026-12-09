package view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class GenosiderInfoWin extends UISprite
   {
      
      public var titleTxtBg:UISkin;
      
      public var sp:UISprite;
      
      public var prizeSp:UISprite;
      
      public var getPrizeBtn:Button;
      
      private var _pageBtn:PageNavigator;
      
      private var _curPage:int = 1;
      
      private var monstArr:Array = [];
      
      private var id:int = 0;
      
      public function GenosiderInfoWin()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("group_bg");
         _loc1_.setSize(490,400);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg_19");
         _loc1_.setSize(476,162);
         _loc1_.x = 6;
         _loc1_.y = 104;
         addChild(_loc1_);
         this.sp = new UISprite();
         addChild(this.sp);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 186;
         this._pageBtn.y = 237;
         addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         var _loc2_:Label = new Label(Globalization.getString("changeRoleWord.2"),TextFormatLib.format_0xFFB932_14px_songti,[FilterLib.glow_0x272727]);
         _loc2_.x = 100;
         _loc2_.y = 290;
         addChild(_loc2_);
         this.prizeSp = new UISprite();
         addChild(this.prizeSp);
         this.getPrizeBtn = new Button(Globalization.getString("changeRoleWord.3"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.getPrizeBtn.x = 200;
         this.getPrizeBtn.y = 340;
         addChild(this.getPrizeBtn);
         this.getPrizeBtn.addEventListener(MouseEvent.CLICK,this.getPrizeHandler);
      }
      
      private function getPrizeHandler(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var arrItem:Array = null;
         var event:MouseEvent = param1;
         if(this.isGetPrize())
         {
            xml = XmlManager.mounts_Reward.elements().(@id == id)[0];
            arrItem = String(xml.@reward).split(",");
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() < arrItem.length)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("changeRoleWord.4"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GETROLEPRIZE,this.id);
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("changeRoleWord.5"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function isGetPrize() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Array = MainData.getInstance().rideHouseData.ridids;
         var _loc3_:int = 0;
         while(_loc3_ < this.monstArr.length)
         {
            if(_loc2_.indexOf(int(this.monstArr[_loc3_])) == -1)
            {
               _loc1_ = false;
               break;
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this.monstArr);
      }
      
      public function updateListData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc7_:XML = null;
         var _loc8_:Array = null;
         var _loc9_:RideHeadItem = null;
         var _loc3_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc4_:int = Math.ceil(_loc3_ / 5);
         this._pageBtn.init(this._curPage,Math.ceil(_loc3_ / 5));
         var _loc5_:int = this._curPage < _loc4_ ? int(this._curPage * 5) : _loc3_;
         _loc2_ = (this._curPage - 1) * 5;
         var _loc6_:int = 0;
         while(_loc2_ < _loc5_)
         {
            _loc7_ = XmlManager.mountsRidingHash[param1[_loc2_]];
            _loc8_ = MainData.getInstance().rideHouseData.ridids;
            _loc9_ = new RideHeadItem();
            _loc9_.x = _loc6_ * 85 + 22;
            _loc9_.y = 110;
            if(_loc8_.indexOf(int(param1[_loc2_])) != -1)
            {
               _loc9_.setData(_loc7_,true);
            }
            else
            {
               _loc9_.setData(_loc7_,false);
            }
            this.sp.addChild(_loc9_);
            _loc6_++;
            _loc2_++;
         }
      }
      
      public function isPrize(param1:Object) : Boolean
      {
         var _loc3_:* = undefined;
         var _loc2_:Boolean = false;
         for(_loc3_ in param1)
         {
            if(_loc3_ == this.id)
            {
               _loc2_ = true;
               break;
            }
         }
         return _loc2_;
      }
      
      public function setInfoData(param1:XML, param2:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:SlotTemplete = null;
         var _loc7_:Slot = null;
         var _loc8_:UISkin = null;
         var _loc9_:UISkin = null;
         while(this.prizeSp.numChildren > 0)
         {
            this.prizeSp.removeChildAt(0);
         }
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         if(param1)
         {
            this.id = int(param1.@id);
            this.monstArr = String(param1.@mounts).split("|");
            this.updateListData(this.monstArr);
            _loc3_ = String(param1.@reward).split(",");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = String(_loc3_[_loc4_]).split("|");
               _loc6_ = new SlotTemplete();
               _loc6_.tempID = _loc5_[0];
               _loc6_.num = _loc5_[1];
               _loc7_ = new Slot();
               _loc7_.x = 210 + 60 * _loc4_;
               _loc7_.y = 280;
               _loc7_.setItem(_loc6_,false,false,false,false);
               this.prizeSp.addChild(_loc7_);
               _loc4_++;
            }
            this.titleTxtBg = UIManager.getUISkin("hasKnowTitle" + this.id.toString());
            this.titleTxtBg.x = -5;
            this.titleTxtBg.y = -20;
            this.sp.addChild(this.titleTxtBg);
            if(this.isPrize(param2))
            {
               this.getPrizeBtn.enabled = false;
            }
            else
            {
               this.getPrizeBtn.enabled = true;
            }
         }
         else
         {
            this.titleTxtBg = UIManager.getUISkin("noKnowTitle");
            this.titleTxtBg.x = 75;
            this.titleTxtBg.y = 20;
            this.sp.addChild(this.titleTxtBg);
            _loc4_ = 0;
            while(_loc4_ < 5)
            {
               _loc9_ = UIManager.getUISkin("noKnowRideBg");
               _loc9_.x = _loc4_ * 85 + 22;
               _loc9_.y = 110;
               this.sp.addChild(_loc9_);
               _loc4_++;
            }
            _loc8_ = UIManager.getUISkin("noKnowPrize");
            _loc8_.x = 210;
            _loc8_.y = 274;
            this.prizeSp.addChild(_loc8_);
            this.getPrizeBtn.enabled = false;
         }
      }
   }
}

