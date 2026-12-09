package union.view.component
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class UnionShopBuildWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopBuildWin";
      
      private var _surplusNum:Label;
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _costLableValue:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _unitCost:int;
      
      private var _unitPoint:int;
      
      private var _donateTotalNum:int;
      
      private var _donateType:int;
      
      private var _surplusDonateNum:int;
      
      private var lbl2:Label;
      
      private var needCostNum:int;
      
      public function UnionShopBuildWin()
      {
         super(288,230);
         this.isLive = false;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(260,172);
         _loc1_.x = 4;
         pane.addChild(_loc1_);
         this.lbl2 = new Label(Globalization.getString("unionShop.7"),TextFormatLib.format_0xFFB932_14px_center);
         this.lbl2.x = 35;
         this.lbl2.y = 15;
         pane.addChild(this.lbl2);
         this._surplusNum = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana,[FilterLib.glow_0x272727]);
         this._surplusNum.x = 184;
         this._surplusNum.y = 12;
         pane.addChild(this._surplusNum);
         var _loc2_:Label = new Label(Globalization.getString("unionShop.31"),TextFormatLib.format_0xffdb14_14px);
         _loc2_.x = 80;
         _loc2_.y = 40;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("unionShop.32"),TextFormatLib.format_0xffb932_12px);
         _loc3_.x = 34;
         _loc3_.y = 68;
         pane.addChild(_loc3_);
         this._numInput = new TextInput("1",95);
         this._numInput.x = 65;
         this._numInput.y = 66;
         this._numInput.restrict = "0-9";
         pane.addChild(this._numInput);
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         var _loc4_:Label = new Label(Globalization.getString("hero.41"),TextFormatLib.format_0xffb932_12px);
         _loc4_.x = 170;
         _loc4_.y = 68;
         pane.addChild(_loc4_);
         this._reduceBtn = new ImgButton(UIManager.getMultiUISkin("minus"));
         this._reduceBtn.x = 194;
         this._reduceBtn.y = 66;
         pane.addChild(this._reduceBtn);
         this._addBtn = new ImgButton(UIManager.getMultiUISkin("plus"));
         this._addBtn.x = 220;
         this._addBtn.y = 66;
         pane.addChild(this._addBtn);
         this._costLableValue = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._costLableValue.y = 100;
         this._costLableValue.width = 254;
         this._costLableValue.autoSize = TextFieldAutoSize.CENTER;
         pane.addChild(this._costLableValue);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 48;
         this._okBtn.y = 130;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,null,78);
         this._cancelBtn.x = 156;
         this._cancelBtn.y = 130;
         pane.addChild(this._cancelBtn);
         this.updateCost(int(this._numInput.text));
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
      }
      
      private function onChangeText(param1:Event) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = 0;
         var _loc2_:int = 0;
         if(this._donateType == 1)
         {
            _loc3_ = Number(MainData.getInstance().userData.belly_num);
            _loc2_ = Math.floor(_loc3_ / this._unitCost);
         }
         else
         {
            _loc4_ = Number(MainData.getInstance().userData.gold_num);
            _loc2_ = Math.floor(_loc4_ / this._unitCost);
         }
         _loc2_ = _loc2_ >= this._surplusDonateNum ? this._surplusDonateNum : _loc2_;
         if(_loc2_ == 0)
         {
            this._numInput.text = String(1);
            return;
         }
         if(int(this._numInput.text) >= _loc2_)
         {
            this._numInput.text = String(_loc2_);
         }
         else
         {
            this._numInput.text = String(int(this._numInput.text));
         }
         this.updateCost(int(this._numInput.text));
      }
      
      private function updateCost(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc2_:int = param1 * this._unitCost;
         this.needCostNum = _loc2_;
         var _loc3_:int = param1 * this._unitPoint;
         if(this._donateType == 1)
         {
            _loc4_ = ChineseString.desNum(_loc2_);
            this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("unionShop.10"),_loc4_,_loc3_);
         }
         else
         {
            this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("unionShop.9"),_loc2_,_loc3_);
         }
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = 0;
         var _loc6_:Number = NaN;
         var _loc7_:Number = 0;
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = 0;
         if(this._donateType == 1)
         {
            _loc4_ = Number(MainData.getInstance().userData.belly_num);
            _loc3_ = Math.floor(_loc4_ / this._unitCost);
         }
         else
         {
            _loc5_ = Number(MainData.getInstance().userData.gold_num);
            _loc3_ = Math.floor(_loc5_ / this._unitCost);
         }
         _loc3_ = _loc3_ >= this._surplusDonateNum ? this._surplusDonateNum : _loc3_;
         switch(_loc2_)
         {
            case this._addBtn:
               if(int(this._numInput.text) >= _loc3_)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) + 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._reduceBtn:
               if(int(this._numInput.text) <= 1)
               {
                  return;
               }
               this._numInput.text = String(int(this._numInput.text) - 1);
               this.updateCost(int(this._numInput.text));
               break;
            case this._okBtn:
               if(int(this._numInput.text) <= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("unionShop.35"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._surplusDonateNum <= 0)
               {
                  if(this._donateType == 1)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("unionShop.34"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("AllBlue.35"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(this._donateType == 1)
               {
                  _loc6_ = Number(MainData.getInstance().userData.belly_num);
                  if(_loc6_ < this._unitCost)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("servicechallengeworship.5"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.TO_BUILD_UNIONSHOP,{
                     "type":1,
                     "num":int(this._numInput.text),
                     "cost":this.needCostNum,
                     "addNum":int(int(this._numInput.text) * this._unitPoint)
                  });
               }
               else
               {
                  _loc7_ = Number(MainData.getInstance().userData.gold_num);
                  if(_loc7_ < this._unitCost)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Gl.25"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.TO_BUILD_UNIONSHOP,{
                     "type":2,
                     "num":int(this._numInput.text),
                     "cost":this.needCostNum,
                     "addNum":int(int(this._numInput.text) * this._unitPoint)
                  });
               }
               this.close();
               break;
            case this._cancelBtn:
               this.close();
         }
      }
      
      public function setData(param1:Object, param2:int = 0) : void
      {
         this._donateType = int(param1.type);
         this._unitCost = int(param1.cost);
         this._donateTotalNum = int(param1.num);
         this._unitPoint = int(param1.ownExp);
         this._surplusDonateNum = int(param2);
         if(this._donateType == 1)
         {
            this.lbl2.text = Globalization.getString("unionShop.8");
            setTitleImageData(UIManager.getUISkin("unionShopBellyBuildTitle").bitmapData,-15);
            this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("unionShop.10"),0,0);
         }
         else
         {
            setTitleImageData(UIManager.getUISkin("unionShopGoldBuildTitle").bitmapData,-15);
            this.lbl2.text = Globalization.getString("unionShop.7");
            this._costLableValue.htmlText = StringUtil.substitute(Globalization.getString("unionShop.9"),0,0);
         }
         this._surplusNum.text = this._surplusDonateNum.toString();
         this.onChangeText(null);
      }
   }
}

