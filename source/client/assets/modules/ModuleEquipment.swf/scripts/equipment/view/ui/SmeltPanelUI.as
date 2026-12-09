package equipment.view.ui
{
   import com.greensock.TweenLite;
   import equipment.data.SmeltData;
   import equipment.data.SmeltManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SmeltPanelUI extends Sprite
   {
      
      public static const RUN_TIME:Number = 0.8;
      
      private var _smeltBottomBg:UISkin;
      
      private var _gradeSwf:MovieClip;
      
      private var _qualitySlotBottom:UISkin;
      
      private var _smeltSwf:MovieClip;
      
      private var _smeltExplode:MovieClip;
      
      private var _smeltBg:UISkin;
      
      private var _smeltTitle:Label;
      
      private var _textBg1:UISkin;
      
      private var _textBg2:UISkin;
      
      private var _productGetLabel:Label;
      
      private var _productGetValue:Label;
      
      private var _smeltQuality:Label;
      
      private var _smeltIcon:Icon;
      
      private var _iconSwf:MovieClip;
      
      private var _explodeSwf:MovieClip;
      
      private var _itemSlot:Slot;
      
      private var _smeltNum:Label;
      
      private var _smeltTypeRadio:SmeltTypeRadio;
      
      private var _smeltBtn:Button;
      
      private var _curSmeltNum:int = 0;
      
      public var startSmeltFun:Function;
      
      public var startProductFun:Function;
      
      public var startQuickFun:Function;
      
      public var iconChangePlay:Function;
      
      public var qualitySlotMoveComplete:Function;
      
      private var _quickSmeltBtn:Button;
      
      public function SmeltPanelUI(param1:String, param2:String, param3:String, param4:String)
      {
         super();
         this._qualitySlotBottom = UIManager.getUISkin("qualitySlot");
         this._qualitySlotBottom.width = 44;
         this._qualitySlotBottom.height = 303;
         this._qualitySlotBottom.y = 9;
         this.addChild(this._qualitySlotBottom);
         var _loc5_:UISkin = UIManager.getUISkin("pro_org3");
         _loc5_.width = 17;
         _loc5_.height = 245;
         _loc5_.x = 13;
         _loc5_.y = 49;
         this.addChild(_loc5_);
         this._smeltSwf = AssetManager.getMc("SmeltSlot");
         this._smeltSwf.x = 22;
         this._smeltSwf.y = 296;
         this.addChild(this._smeltSwf);
         this._smeltSwf.mask = _loc5_;
         var _loc6_:UISkin = UIManager.getUISkin("slotBorder");
         _loc6_.y = 9;
         this.addChild(_loc6_);
         this._smeltExplode = AssetManager.getMc("ExplodeQuality");
         this._smeltExplode.x = 22;
         this._smeltExplode.y = 166;
         this._smeltExplode.gotoAndStop(this._smeltExplode.totalFrames);
         this._smeltBg = UIManager.getUISkin("pane_bg");
         this._smeltBg.width = 209;
         this._smeltBg.height = 354;
         this._smeltBg.x = 50;
         this.addChild(this._smeltBg);
         this._textBg1 = UIManager.getUISkin("areaBack");
         this._textBg1.x = 55;
         this._textBg1.y = 70;
         this._textBg1.width = 192;
         this._textBg1.height = 90;
         this.addChild(this._textBg1);
         this._textBg2 = UIManager.getUISkin("areaBack");
         this._textBg2.x = 55;
         this._textBg2.y = 162;
         this._textBg2.width = 192;
         this._textBg2.height = 116;
         this.addChild(this._textBg2);
         this._smeltTitle = new Label(param1,TextFormatLib.format_0xebce82_12px,null,true);
         this._smeltTitle.x = 50;
         this._smeltTitle.y = 2;
         this._smeltTitle.autoSize = "center";
         this._smeltTitle.width = 209;
         this.addChild(this._smeltTitle);
         this._productGetLabel = new Label(Globalization.gongxihuode,TextFormatLib.greenNormal_12px);
         this._productGetLabel.x = 70;
         this._productGetLabel.y = 32;
         this._productGetLabel.visible = false;
         this.addChild(this._productGetLabel);
         this._productGetValue = new Label("",TextFormatLib.format_0xFFB932_12px,null,true);
         this._productGetValue.x = 150;
         this._productGetValue.y = 32;
         this._productGetValue.autoSize = "center";
         this._productGetValue.width = 104;
         this._productGetValue.visible = false;
         this.addChild(this._productGetValue);
         this._smeltQuality = new Label("",TextFormatLib.format_0x00f6ff_14px,null,true);
         this._smeltQuality.x = 40;
         this._smeltQuality.y = 48;
         this._smeltQuality.autoSize = "center";
         this._smeltQuality.width = 209;
         this.addChild(this._smeltQuality);
         this._smeltIcon = new Icon();
         this._smeltIcon.x = 121;
         this._smeltIcon.y = 74;
         this._smeltIcon.setData(UrlManager.getEquipmentUrl(param2));
         this.addChild(this._smeltIcon);
         this._iconSwf = AssetManager.getMc(param3);
         this._iconSwf.x = 130;
         this._iconSwf.y = 83;
         this._iconSwf.stop();
         this._iconSwf.visible = false;
         this.addChild(this._iconSwf);
         this._itemSlot = new Slot();
         this._explodeSwf = AssetManager.getMc("TalksRefreshOver");
         this._explodeSwf.stop();
         this._smeltNum = new Label("",TextFormatLib.greenNormal_12px,null,true);
         this._smeltNum.x = 50;
         this._smeltNum.y = 138;
         this._smeltNum.autoSize = "center";
         this._smeltNum.width = 209;
         this.addChild(this._smeltNum);
         this._smeltTypeRadio = new SmeltTypeRadio();
         this._smeltTypeRadio.x = 90;
         this._smeltTypeRadio.y = 170;
         this._smeltTypeRadio.getGoldSmeltType();
         this._smeltTypeRadio.setRadioName(param4);
         this.addChild(this._smeltTypeRadio);
         this._smeltBtn = new Button(Globalization.kaishironglian,null,90,UIManager.getMultiUISkin("btn_normal"));
         this._smeltBtn.x = 110;
         this._smeltBtn.y = 280;
         this._smeltBtn.width = 90;
         this._smeltBtn.height = 31;
         this.addChild(this._smeltBtn);
         this._quickSmeltBtn = new Button(Globalization.getString("equipment.73"),null,90,UIManager.getMultiUISkin("button_red"));
         this._quickSmeltBtn.x = 110;
         this._quickSmeltBtn.y = 310;
         this._quickSmeltBtn.width = 90;
         this._quickSmeltBtn.height = 31;
         this.addChild(this._quickSmeltBtn);
         this.setQuickBtn();
      }
      
      public function close() : void
      {
         if(this._gradeSwf)
         {
            this._gradeSwf.stop();
            this._gradeSwf.parent && this._gradeSwf.parent.removeChild(this._gradeSwf);
         }
      }
      
      private function setQuickBtn() : void
      {
         var vipId:int = 0;
         var myVipInfo:XML = null;
         var openStr:String = null;
         var arr:Array = null;
         var vipLvl:int = 0;
         var needLvl:int = 0;
         vipId = int(MainData.getInstance().userData.vip);
         myVipInfo = XmlManager.vipConfing.elements().(@level == vipId)[0];
         openStr = myVipInfo.@smeltingLevel;
         arr = openStr.split("|");
         vipLvl = int(arr[0]);
         needLvl = int(arr[1]);
         if(MainData.getInstance().groupData.roleModle.level >= needLvl || Boolean(vipLvl))
         {
            this._quickSmeltBtn.enabled = true;
            this._quickSmeltBtn.filters = [];
            this._quickSmeltBtn.setToolTip(Globalization.getString("equipment.72"));
            this._quickSmeltBtn.addEventListener(MouseEvent.CLICK,this.smeltQuickHandler);
         }
         else
         {
            this._quickSmeltBtn.filters = [FilterLib.enbaleFilter];
            this._quickSmeltBtn.setToolTip(Globalization.getString("equipment.71"));
            this._quickSmeltBtn.removeEventListener(MouseEvent.CLICK,this.smeltQuickHandler);
         }
      }
      
      private function controllQualitySlot(param1:int, param2:int, param3:int) : void
      {
         var prevQualityInfoArr:Array = null;
         var curQualityInfoArr:Array = null;
         var maxQuality:int = 0;
         var firstTime:int = 0;
         var curQuality:int = param1;
         var prevQuality:int = param2;
         var type:int = param3;
         if(this._gradeSwf)
         {
            this._gradeSwf.parent && this._gradeSwf.parent.removeChild(this._gradeSwf);
         }
         prevQualityInfoArr = SmeltManager.getQualityGradeInfo(prevQuality,type);
         curQualityInfoArr = SmeltManager.getQualityGradeInfo(curQuality,type);
         curQuality -= curQualityInfoArr[1];
         maxQuality = curQualityInfoArr[2] - curQualityInfoArr[1];
         if(prevQualityInfoArr[3] < curQualityInfoArr[3])
         {
            this._gradeSwf = prevQualityInfoArr[0] as MovieClip;
            if(this._gradeSwf != null)
            {
               this.addChild(this._gradeSwf);
            }
            firstTime = this._smeltSwf.y < 133 ? int(RUN_TIME / 2) : int(RUN_TIME);
            TweenLite.to(this._smeltSwf,firstTime,{
               "y":51,
               "onComplete":function():void
               {
                  var len:* = undefined;
                  var i:* = undefined;
                  _smeltSwf.y = 296;
                  if(curQualityInfoArr[3] - prevQualityInfoArr[3] > 1)
                  {
                     len = curQualityInfoArr[3] - prevQualityInfoArr[3];
                     i = 0;
                     while(i < len)
                     {
                        if(i < len - 1)
                        {
                           changeGradeSwf(SmeltManager.getGradeSwf(prevQualityInfoArr[3] + i + 1,type));
                           playExplodeSwf();
                           TweenLite.to(_smeltSwf,RUN_TIME,{
                              "y":51,
                              "onComplete":function():void
                              {
                                 _smeltSwf.y = 296;
                                 TweenLite.to(_smeltSwf,RUN_TIME,{
                                    "y":296 - 246 * (curQuality / maxQuality),
                                    "onComplete":function():void
                                    {
                                       qualitySlotMoveComplete && qualitySlotMoveComplete();
                                    }
                                 });
                                 changeGradeSwf(SmeltManager.getGradeSwf(curQualityInfoArr[3],type));
                                 playExplodeSwf();
                              }
                           });
                        }
                        i++;
                     }
                  }
                  else
                  {
                     TweenLite.to(_smeltSwf,RUN_TIME,{
                        "y":296 - 246 * (curQuality / maxQuality),
                        "onComplete":function():void
                        {
                           qualitySlotMoveComplete && qualitySlotMoveComplete();
                        }
                     });
                     changeGradeSwf(SmeltManager.getGradeSwf(curQualityInfoArr[3],type));
                     playExplodeSwf();
                  }
               }
            });
         }
         else
         {
            this._gradeSwf = curQualityInfoArr[0] as MovieClip;
            if(this._gradeSwf != null)
            {
               this.addChild(this._gradeSwf);
               this._gradeSwf.gotoAndStop(12);
            }
            if(curQuality <= 0)
            {
               this._smeltSwf.y = 296;
               this.qualitySlotMoveComplete && this.qualitySlotMoveComplete();
            }
            else
            {
               TweenLite.to(this._smeltSwf,0.6,{
                  "y":296 - 246 * (curQuality / maxQuality),
                  "onComplete":function():void
                  {
                     qualitySlotMoveComplete && qualitySlotMoveComplete();
                  }
               });
            }
         }
      }
      
      public function changeQuickSmeltSwf(param1:int, param2:int) : void
      {
         if(this._gradeSwf)
         {
            this._gradeSwf.parent && this._gradeSwf.parent.removeChild(this._gradeSwf);
         }
         var _loc3_:Array = SmeltManager.getQualityGradeInfo(param1,param2);
         this._gradeSwf = _loc3_[0] as MovieClip;
         if(this._gradeSwf != null)
         {
            this.addChild(this._gradeSwf);
         }
         var _loc4_:XMLList = XmlManager.smeltConf.smelting;
         var _loc5_:String = _loc4_.@gradeQuality;
         var _loc6_:Array = _loc5_.split(",");
         var _loc7_:Array = [];
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         while(_loc11_ < _loc6_.length)
         {
            _loc7_.push(_loc6_[_loc11_].split("|"));
            _loc11_++;
         }
         var _loc12_:int = 0;
         while(_loc12_ < _loc7_.length)
         {
            if(_loc12_ < 9)
            {
               if(param1 > _loc7_[_loc12_][1] && param1 <= _loc7_[_loc12_ + 1][1])
               {
                  _loc8_ = int(_loc7_[_loc12_ + 1][0]);
                  _loc10_ = int(_loc7_[_loc12_ + 1][1]);
               }
               else if(param1 < _loc7_[_loc12_][1] && _loc12_ == 0)
               {
                  _loc8_ = 0;
                  _loc10_ = int(_loc7_[_loc12_][1]);
               }
            }
            else if(_loc12_ >= 9)
            {
               if(param1 >= 7700)
               {
                  _loc8_ = 9;
               }
            }
            _loc12_++;
         }
         this.changeGradeSwf(SmeltManager.getGradeSwf(_loc8_,param2));
         TweenLite.to(this._smeltSwf,RUN_TIME,{"y":296 - 246 * (param1 / _loc10_)});
         this.playExplodeSwf();
         if(_loc8_ == 0)
         {
            this._gradeSwf.gotoAndStop(12);
         }
      }
      
      private function changeGradeSwf(param1:MovieClip) : void
      {
         if(this._gradeSwf)
         {
            this._gradeSwf.parent && this._gradeSwf.parent.removeChild(this._gradeSwf);
         }
         if(param1)
         {
            this._gradeSwf = param1;
            addChild(this._gradeSwf);
            this._gradeSwf.gotoAndPlay(1);
         }
      }
      
      public function playExplodeSwf() : void
      {
         this.addChild(this._smeltExplode);
         this._smeltExplode.gotoAndPlay(1);
      }
      
      public function setSmeltData(param1:SmeltData, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:SlotItem = null;
         this.controllQualitySlot(param1.smeltQuality,param3,param2);
         this._productGetValue.text = StringUtil.substitute(Globalization.zhuangbeimingcheng,param1.getEquipmentName);
         this._productGetLabel.visible = param1.getEquipmentName != "" ? true : false;
         this._productGetValue.visible = param1.getEquipmentName != "" ? true : false;
         this._smeltQuality.text = StringUtil.substitute(Globalization.ronglianpinzhi,param1.smeltQuality.toString());
         this._smeltNum.text = StringUtil.substitute(Globalization.rongliancishu,param1.smeltTimes,Environment.EQUIPMENT_NUM);
         if(param1.productItem.length != 0)
         {
            _loc5_ = new SlotItem();
            _loc5_.item = param1.productItem[0];
            this._itemSlot.setItem(_loc5_);
         }
         this._curSmeltNum = param1.smeltTimes;
         this._smeltTypeRadio.bellyRadio.text = StringUtil.substitute(Globalization.ronglianbeili,SmeltManager.getSmeltBelly(param4));
         if(this._curSmeltNum < Environment.EQUIPMENT_NUM)
         {
            this._smeltTypeRadio.setTypeRadioStatus(true,[]);
            this._smeltBtn.text = Globalization.kaishironglian;
         }
         else
         {
            this._smeltTypeRadio.setTypeRadioStatus(false,[FilterLib.enbaleFilter]);
            this._smeltBtn.text = Globalization.kaishizhizuo;
         }
      }
      
      public function setQuickSmeltData(param1:SmeltData, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:SlotItem = null;
         this._productGetValue.text = StringUtil.substitute(Globalization.zhuangbeimingcheng,param1.getEquipmentName);
         this._productGetLabel.visible = param1.getEquipmentName != "" ? true : false;
         this._productGetValue.visible = param1.getEquipmentName != "" ? true : false;
         this._smeltQuality.text = StringUtil.substitute(Globalization.ronglianpinzhi,param4.toString());
         this._smeltNum.text = StringUtil.substitute(Globalization.rongliancishu,param1.smeltTimes,Environment.EQUIPMENT_NUM);
         if(param1.productItem.length != 0)
         {
            _loc5_ = new SlotItem();
            _loc5_.item = param1.productItem[param3];
            this._itemSlot.setItem(_loc5_);
         }
      }
      
      public function refreshQuickPanel(param1:SmeltData, param2:int, param3:int, param4:int) : void
      {
         this._productGetValue.text = StringUtil.substitute(Globalization.zhuangbeimingcheng,param1.getEquipmentName);
         this._productGetLabel.visible = param1.getEquipmentName != "" ? true : false;
         this._productGetValue.visible = param1.getEquipmentName != "" ? true : false;
         this._smeltQuality.text = StringUtil.substitute(Globalization.ronglianpinzhi,param3.toString());
         this._smeltNum.text = StringUtil.substitute(Globalization.rongliancishu,param4,Environment.EQUIPMENT_NUM);
      }
      
      public function changeSmeltBelly(param1:int) : void
      {
         this._smeltTypeRadio.bellyRadio.text = StringUtil.substitute(Globalization.ronglianbeili,SmeltManager.getSmeltBelly(param1));
      }
      
      public function setRadioView(param1:int) : void
      {
         var _loc2_:int = int(this._smeltTypeRadio.smeltRadioBtnArr.length);
         if(param1 < Environment.EQUIPMENT_NUM)
         {
            this._smeltBtn.removeEventListener(MouseEvent.CLICK,this.getItemHandler);
            this._smeltBtn.addEventListener(MouseEvent.CLICK,this.smeltItemHandler);
         }
         else
         {
            this._smeltBtn.removeEventListener(MouseEvent.CLICK,this.smeltItemHandler);
            this._smeltBtn.addEventListener(MouseEvent.CLICK,this.getItemHandler);
         }
      }
      
      public function forbidSmeltBtn() : void
      {
         this._smeltBtn.removeEventListener(MouseEvent.CLICK,this.smeltItemHandler);
         this._smeltBtn.removeEventListener(MouseEvent.CLICK,this.getItemHandler);
      }
      
      private function smeltItemHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = this._smeltIcon.localToGlobal(new Point(9,9));
         var _loc3_:Point = this._smeltSwf.localToGlobal(new Point(0,-10));
         this.startSmeltFun && this.startSmeltFun(this._smeltTypeRadio.selButtonId,_loc2_,_loc3_);
      }
      
      private function smeltQuickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = this._smeltIcon.localToGlobal(new Point(9,9));
         var _loc3_:Point = this._smeltSwf.localToGlobal(new Point(0,-10));
         this.startQuickFun && this.startQuickFun(this._smeltTypeRadio.selButtonId,_loc2_,_loc3_);
      }
      
      private function getItemHandler(param1:MouseEvent) : void
      {
         this.startProductFun && this.startProductFun();
      }
      
      public function getItemPlay() : void
      {
         this._iconSwf.gotoAndPlay(1);
         this._iconSwf.addEventListener(Event.ENTER_FRAME,this.onSwfEnterFrame);
         this._iconSwf.visible = true;
         this._smeltBtn.mouseEnabled = false;
         this._smeltBtn.filters = [FilterLib.enbaleFilter];
      }
      
      private function onSwfEnterFrame(param1:Event) : void
      {
         if(this._iconSwf.currentFrame == this._iconSwf.totalFrames)
         {
            this._iconSwf.gotoAndStop(1);
            this._iconSwf.visible = false;
            this._iconSwf.removeEventListener(Event.ENTER_FRAME,this.onSwfEnterFrame);
            this.iconChangePlay && this.iconChangePlay();
         }
      }
      
      public function iconMotionToBag() : void
      {
         var _loc1_:Point = this._smeltIcon.localToGlobal(new Point(9,9));
         this._itemSlot.x = _loc1_.x;
         this._itemSlot.y = _loc1_.y;
         Core.mainView.addChild(this._itemSlot);
         this._itemSlot.visible = true;
         this._explodeSwf.x = _loc1_.x + 24;
         this._explodeSwf.y = _loc1_.y + 27;
         Core.mainView.addChild(this._explodeSwf);
         this._explodeSwf.play();
         TweenLite.to(this._itemSlot,1,{
            "x":Core.stgW - 135,
            "y":4,
            "delay":1,
            "scaleX":0.3,
            "scaleY":0.3,
            "visible":false,
            "onComplete":this.itemToBagComplete,
            "onCompleteParams":[this._itemSlot]
         });
      }
      
      private function itemToBagComplete(param1:Slot) : void
      {
         Core.mainView && Core.mainView.removeChild(param1);
         Core.mainView && Core.mainView.removeChild(this._explodeSwf);
         param1.clearInfo();
         param1.scaleX = 1;
         param1.scaleY = 1;
         this._smeltBtn.mouseEnabled = true;
         this._smeltBtn.filters = [];
         this.setRadioView(this._curSmeltNum);
      }
   }
}

