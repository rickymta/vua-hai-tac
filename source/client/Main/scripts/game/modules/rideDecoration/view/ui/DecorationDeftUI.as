package game.modules.rideDecoration.view.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.rideDecoration.RideDecorationData;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationDeftUI extends UISprite
   {
      
      public var pebbleNum:Label;
      
      public var deftPebbleNum:Label;
      
      public var deftButtom:Button;
      
      public var replaceBtn:Button;
      
      public var oldNatureArr:Array = [];
      
      public var natureSp:UISprite;
      
      public var natureNewSp:UISprite;
      
      public var natureArr:Array = [];
      
      public var _id:int;
      
      public var _suitId:int;
      
      public var _ids:Array = [];
      
      public var costPebble:int;
      
      public var costDeftPebble:int;
      
      public function DecorationDeftUI()
      {
         var _loc5_:Label = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("natue_bg");
         _loc1_.setSize(352,271);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("refine.3"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 55;
         _loc2_.y = 7;
         this.addChild(_loc2_);
         this.natureSp = new UISprite();
         this.addChild(this.natureSp);
         var _loc3_:UISkin = UIManager.getUISkin("arrow");
         _loc3_.x = 165;
         _loc3_.y = 70;
         this.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("refine.4"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 250;
         _loc4_.y = 7;
         this.addChild(_loc4_);
         this.natureNewSp = new UISprite();
         this.addChild(this.natureNewSp);
         this.replaceBtn = new Button(Globalization.getString("refine.5"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.replaceBtn.setTextOffset(0,-2);
         this.replaceBtn.x = 240;
         this.replaceBtn.y = 210;
         this.replaceBtn.enabled = false;
         this.addChild(this.replaceBtn);
         _loc5_ = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 20;
         _loc5_.y = 218;
         _loc5_.htmlText = Globalization.getString("refine.6");
         this.addChild(_loc5_);
         this.pebbleNum = new Label("0",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.pebbleNum.x = 100;
         this.pebbleNum.y = 218;
         this.addChild(this.pebbleNum);
         var _loc6_:Label = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 20;
         _loc6_.y = 238;
         _loc6_.htmlText = Globalization.getString("refine.7");
         this.addChild(_loc6_);
         this.deftPebbleNum = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.deftPebbleNum.x = 100;
         this.deftPebbleNum.y = 238;
         var _loc7_:int = MainData.getInstance().bagData.userBag.numItems(120039);
         this.deftPebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc7_,0);
         this.addChild(this.deftPebbleNum);
         this.deftButtom = new Button(Globalization.getString("refine.1"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("btn_normal"));
         this.deftButtom.x = 241;
         this.deftButtom.y = 236;
         this.addChild(this.deftButtom);
         var _loc8_:UISprite = new UISprite();
         _loc8_.y = 276;
         this.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("pane_bg");
         _loc9_.setSize(354,100);
         _loc8_.addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("refine.1"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc10_.x = 150;
         _loc10_.y = 1;
         _loc8_.addChild(_loc10_);
         var _loc11_:Label = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         _loc11_.text = Globalization.getString("refine.9");
         _loc11_.x = 12;
         _loc11_.y = 30;
         _loc11_.multiline = true;
         _loc11_.wordWrap = true;
         _loc11_.width = 330;
         _loc8_.addChild(_loc11_);
         this.replaceBtn.addEventListener(MouseEvent.CLICK,this.replaceHandler);
         this.deftButtom.addEventListener(MouseEvent.CLICK,this.natureHandler);
      }
      
      private function replaceHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_DECORATIONREPLACE,{"id":this._id});
      }
      
      private function natureHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var decorationData:RideDecorationData = null;
         var hasDeft:int = 0;
         var _ids:Array = null;
         var i:int = 0;
         var dicorationInfo:DecorationInfo = null;
         var event:MouseEvent = param1;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            decorationData = MainData.getInstance().rideDecorationData;
            hasDeft = MainData.getInstance().bagData.userBag.numItems(120039);
            if(decorationData.resource < this.costPebble)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("refine.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(hasDeft < this.costDeftPebble)
            {
               if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_COSTGOLD_NATURE))
               {
                  if(MainData.getInstance().userData.gold_num < 20 * (this.costDeftPebble - hasDeft))
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("refine.12"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  _ids = [];
                  i = 0;
                  while(i < this.natureArr.length)
                  {
                     if(DecorationItem(this.natureArr[i]).lock.visible)
                     {
                        _ids.push(DecorationItem(this.natureArr[i])._itemData.id);
                     }
                     i++;
                  }
                  dicorationInfo = DecorationManager.getDecorationInfoById(this._id);
                  if(Boolean(_ids && _ids.length != 0) && Boolean(_ids.length == this.natureArr.length) && _ids.length == dicorationInfo.deftNum)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("refine.22"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.CS_DECORATIONDEFTNATURE,{
                     "suitID":this._id,
                     "ids":_ids
                  });
                  return;
               }
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
               {
                  var pop:ConfirmSwitchShowWindow = null;
                  var dt:Array = null;
                  var _check:Function = null;
                  var _confirmCallback:Function = null;
                  var popTXT:String = param1;
                  var note:String = param2;
                  var node:int = param3;
                  var onlyName:String = param4;
                  _check = function():void
                  {
                     dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                     AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
                  };
                  _confirmCallback = function():void
                  {
                     if(MainData.getInstance().userData.gold_num < 20 * (costDeftPebble - hasDeft))
                     {
                        AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("refine.12"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                        return;
                     }
                     var _loc1_:Array = [];
                     var _loc2_:int = 0;
                     while(_loc2_ < natureArr.length)
                     {
                        if(DecorationItem(natureArr[_loc2_]).lock.visible)
                        {
                           _loc1_.push(DecorationItem(natureArr[_loc2_])._itemData.id);
                        }
                        _loc2_++;
                     }
                     var _loc3_:DecorationInfo = DecorationManager.getDecorationInfoById(_id);
                     if(Boolean(_loc1_ && _loc1_.length != 0) && Boolean(_loc1_.length == natureArr.length) && _loc1_.length == _loc3_.deftNum)
                     {
                        AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("refine.22"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                        return;
                     }
                     AppFacade.instance.sendNotification(NoticeConst.CS_DECORATIONDEFTNATURE,{
                        "suitID":_id,
                        "ids":_loc1_
                     });
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(Core.topView,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(StringUtil.substitute(Globalization.getString("refine.11"),20 * (this.costDeftPebble - hasDeft)),NoticeConst.CS_DECORATIONDEFTNATURE,CloseNoticeFuncNode.NODE_COSTGOLD_NATURE,"CS_DECORATIONDEFTNATURE");
            }
            else
            {
               _ids = [];
               i = 0;
               while(i < this.natureArr.length)
               {
                  if(DecorationItem(this.natureArr[i]).lock.visible)
                  {
                     _ids.push(DecorationItem(this.natureArr[i])._itemData.id);
                  }
                  i++;
               }
               if(this._id == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("refine.13"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               dicorationInfo = DecorationManager.getDecorationInfoById(this._id);
               if(Boolean(_ids && _ids.length != 0) && Boolean(_ids.length == this.natureArr.length) && _ids.length == dicorationInfo.deftNum)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("refine.22"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.CS_DECORATIONDEFTNATURE,{
                  "suitID":this._id,
                  "ids":_ids
               });
            }
         }
      }
      
      public function replaceData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc9_:DecorationItem = null;
         this.natureArr = [];
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
         var _loc2_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc3_:Array = _loc2_.getDecorationOldIDsNature(this._suitId,this._id);
         var _loc4_:Array = _loc2_.getDecorationNewIDsNature(this._suitId,this._id);
         this._ids = _loc2_.getLockIds(this._id);
         _loc3_ = _loc4_.slice();
         _loc2_.delNature(this._suitId,this._id);
         _loc2_.addOldNature(this._suitId,this._id,_loc3_);
         if(_loc3_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc9_ = new DecorationItem(true);
               _loc9_.x = 12;
               _loc9_.y = 25 + 25 * _loc6_;
               _loc9_.setData(_loc3_[_loc6_],this._ids);
               this.natureSp.addChild(_loc9_);
               this.natureArr.push(_loc9_);
               _loc9_.addEventListener(DecorationItem.CHANGENUM,this.lockHandler);
               _loc6_++;
            }
         }
         this.replaceBtn.enabled = false;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < this.natureArr.length)
         {
            if(DecorationItem(this.natureArr[_loc6_]).lock.visible)
            {
               _loc5_ += 1;
            }
            _loc6_++;
         }
         var _loc7_:int = MainData.getInstance().bagData.userBag.numItems(120039);
         this.deftPebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc7_,_loc5_);
         this.costDeftPebble = _loc5_;
         var _loc8_:Boolean = _loc2_.isEquip(this._id);
         (_loc8_) && AppFacade.instance.sendNotification(NoticeConst.CS_RIDE_DECORATION_PROPERTY);
      }
      
      public function updataData(param1:Object, param2:Array) : void
      {
         var _loc8_:int = 0;
         var _loc9_:DecorationItem = null;
         var _loc3_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc4_:DecorationInfo = DecorationManager.getDecorationInfoById(this._id);
         _loc3_.resource -= this.costPebble;
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         var _loc5_:Array = _loc3_.getLockIds(this._id);
         if(_loc5_)
         {
            _loc3_.changeLock(this._id,param2);
         }
         else
         {
            _loc3_.lockid.push({
               "id":this._id,
               "lock":param2
            });
         }
         var _loc6_:Array = _loc3_.getDecorationNewIDsNature(this._suitId,this._id);
         _loc3_.addNature(this._suitId,this._id,param1);
         _loc6_ = param1 as Array;
         if((Boolean(_loc6_)) && _loc6_.length != 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc9_ = new DecorationItem(false);
               _loc9_.x = 186;
               _loc9_.y = 25 + 25 * _loc8_;
               _loc9_.setData(_loc6_[_loc8_]);
               this.natureNewSp.addChild(_loc9_);
               _loc8_++;
            }
            this.replaceBtn.enabled = true;
         }
         else
         {
            this.replaceBtn.enabled = false;
         }
         var _loc7_:int = MainData.getInstance().bagData.userBag.numItems(120039);
         this.deftPebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc7_,this.costDeftPebble);
         this.pebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc3_.resource,_loc4_.expend);
      }
      
      public function clearInfo() : void
      {
         this._ids = [];
         this._id = 0;
         this._suitId = 0;
         this.deftPebbleNum.htmlText = "0/0";
         this.pebbleNum.htmlText = "0";
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc8_:DecorationItem = null;
         this._ids = [];
         this._id = param1.id;
         this._suitId = param1.suitId;
         var _loc2_:RideDecorationData = MainData.getInstance().rideDecorationData;
         this._ids = _loc2_.getLockIds(this._id);
         while(this.natureSp.numChildren > 0)
         {
            this.natureSp.removeChildAt(0);
         }
         while(this.natureNewSp.numChildren > 0)
         {
            this.natureNewSp.removeChildAt(0);
         }
         this.natureArr = [];
         var _loc3_:DecorationInfo = DecorationManager.getDecorationInfoById(this._id);
         this.pebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc2_.resource,_loc3_.expend);
         this.costPebble = _loc3_.expend;
         var _loc4_:int = MainData.getInstance().bagData.userBag.numItems(120039);
         this.deftPebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc4_,this._ids.length);
         this.costDeftPebble = 0;
         var _loc5_:Array = param1.natureOld;
         var _loc6_:Array = param1.natureNew;
         if(_loc5_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc8_ = new DecorationItem(true);
               _loc8_.x = 12;
               _loc8_.y = 25 + 25 * _loc7_;
               _loc8_.setData(_loc5_[_loc7_],this._ids);
               this.natureSp.addChild(_loc8_);
               this.natureArr.push(_loc8_);
               _loc8_.addEventListener(DecorationItem.CHANGENUM,this.lockHandler);
               _loc7_++;
            }
         }
         if(Boolean(_loc6_) && _loc6_.length != 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc8_ = new DecorationItem(false);
               _loc8_.x = 186;
               _loc8_.y = 25 + 25 * _loc7_;
               _loc8_.setData(_loc6_[_loc7_]);
               this.natureNewSp.addChild(_loc8_);
               _loc7_++;
            }
            this.replaceBtn.enabled = true;
         }
         else
         {
            this.replaceBtn.enabled = false;
         }
      }
      
      private function lockHandler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this.natureArr.length)
         {
            if(DecorationItem(this.natureArr[_loc3_]).lock.visible)
            {
               _loc2_ += 1;
            }
            _loc3_++;
         }
         var _loc4_:int = MainData.getInstance().bagData.userBag.numItems(120039);
         this.deftPebbleNum.htmlText = StringUtil.substitute("{0}/{1}",_loc4_,_loc2_);
         this.costDeftPebble = _loc2_;
      }
   }
}

