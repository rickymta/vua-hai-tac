package game.modules.user.view.HeroInfoBoard.heroInfoPanel.precious
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.UIManager;
   import game.modules.user.model.RequestSendGoldADT;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroPreciouseSendGoldWindow extends ScaleWindow
   {
      
      public static const NAME:String = "HeroPreciouseSendGoldWindow";
      
      private var heroModel:HeroDetailData;
      
      public var backSkin:UISkin;
      
      public var labelSkin:UISkin;
      
      public var heartSkin:UISkin;
      
      public var line1:Label;
      
      public var line2:Label;
      
      public var line3:Label;
      
      public var expLabel:Label;
      
      public var expValue:Label;
      
      public var ok:Button;
      
      public var cancle:Button;
      
      public var line1String:String = Globalization.getString("hero.99");
      
      public var line2String:String = Globalization.getString("hero.100");
      
      public var line3String:String = Globalization.getString("hero.101");
      
      public var expLabelString:String = Globalization.getString("hero.102");
      
      public var cancleString:String = Globalization.getString("Globalization.38");
      
      public var expValueString:String = Globalization.getString("hero.103");
      
      public var okString:String = Globalization.getString("Globalization.37");
      
      public var expLabelString2:String = Globalization.getString("hero.104");
      
      public var expLabelStringForRole:String = Globalization.getString("hero.114");
      
      public var expValueStringForRole:String = Globalization.getString("hero.115");
      
      public var expLabelString2ForRole:String = Globalization.getString("hero.116");
      
      public function HeroPreciouseSendGoldWindow()
      {
         super(UIManager.getUISkin("win_guide"));
         this.setSize(306,265);
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.backSkin = UIManager.getUISkin("pane_bg_light");
         this.backSkin.x = 12;
         this.backSkin.y = 33;
         this.backSkin.width = 288;
         this.backSkin.height = 177;
         this.addChild(this.backSkin);
         this.labelSkin = UIManager.getUISkin("text_bg_11");
         this.labelSkin.x = 135;
         this.labelSkin.y = 169;
         this.labelSkin.width = 114;
         this.labelSkin.height = 20;
         this.addChild(this.labelSkin);
         this.heartSkin = UIManager.getUISkin("hero_heart_preciouse");
         this.heartSkin.x = 135;
         this.heartSkin.y = 168;
         this.heartSkin.width = 25;
         this.heartSkin.height = 22;
         this.addChild(this.heartSkin);
         this.line1 = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line1.x = 92;
         this.line1.y = 50;
         this.addChild(this.line1);
         this.line1.htmlText = StringUtil.substitute(this.line1String,10);
         this.line2 = new Label(this.line2String,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line2.x = 57;
         this.line2.y = 73;
         this.addChild(this.line2);
         this.line2.htmlText = StringUtil.substitute(this.line2String,10);
         this.line3 = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line3.x = 88;
         this.line3.y = 96;
         this.addChild(this.line3);
         this.line3.htmlText = StringUtil.substitute(this.line3String,10);
         this.expLabel = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.expLabel.x = 31;
         this.expLabel.y = 137;
         this.addChild(this.expLabel);
         this.expLabel.htmlText = StringUtil.substitute(this.expLabelString2,[30,1850]);
         this.expValue = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.expValue.x = 64;
         this.expValue.y = 169;
         this.addChild(this.expValue);
         this.expValue.htmlText = StringUtil.substitute(this.expValueString,10);
         this.ok = new Button(this.okString,null,120,UIManager.getMultiUISkin("button_big"));
         this.ok.x = 52;
         this.ok.y = 218;
         this.ok.width = 76;
         this.ok.height = 30;
         this.addChild(this.ok);
         this.cancle = new Button(this.cancleString,null,120,UIManager.getMultiUISkin("button_big"));
         this.cancle.x = 179;
         this.cancle.y = 218;
         this.cancle.width = 76;
         this.cancle.height = 30;
         this.addChild(this.cancle);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc2_:uint = uint(param1);
         this.heroModel = MainData.getInstance().groupData.indexHeroByid(_loc2_);
         if(this.heroModel)
         {
            _loc3_ = uint(MainData.getInstance().userData.fressSendGoldLeftTime);
            _loc4_ = uint(MainData.getInstance().userData.canSendGoldLeftTime);
            _loc5_ = MainData.getInstance().userData.getAddGoodwillCostGold();
            _loc6_ = MainData.getInstance().userData.getAddGoodwillValue();
            this.line1.htmlText = StringUtil.substitute(this.line1String,_loc3_);
            this.line3.htmlText = StringUtil.substitute(this.line3String,_loc4_);
            if(MainData.getInstance().userData.fressSendGoldLeftTime > 0)
            {
               if(this.heroModel.isRole)
               {
                  this.expLabel.htmlText = StringUtil.substitute(this.expLabelStringForRole,_loc6_);
               }
               else
               {
                  this.expLabel.htmlText = StringUtil.substitute(this.expLabelString,_loc6_);
               }
            }
            else if(this.heroModel.isRole)
            {
               this.expLabel.htmlText = StringUtil.substitute(this.expLabelString2ForRole,_loc5_,_loc6_);
            }
            else
            {
               this.expLabel.htmlText = StringUtil.substitute(this.expLabelString2,_loc5_,_loc6_);
            }
            if(this.heroModel.isRole)
            {
               this.expValue.htmlText = StringUtil.substitute(this.expValueStringForRole,_loc6_);
            }
            else
            {
               this.expValue.htmlText = StringUtil.substitute(this.expValueString,_loc6_);
            }
            this.ok.addEventListener(MouseEvent.CLICK,this.onClickOK);
            this.cancle.addEventListener(MouseEvent.CLICK,this.onClickCancle);
         }
         else
         {
            this.close();
         }
      }
      
      protected function onClickCancle(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.close();
      }
      
      protected function onClickOK(param1:MouseEvent) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:Boolean = false;
         var _loc4_:String = null;
         var _loc5_:RequestSendGoldADT = null;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         if(this.heroModel)
         {
            _loc3_ = this.heroModel.isOverMaxPreciouseLevel(_loc2_);
            if(_loc3_)
            {
               _loc4_ = Globalization.getString("hero.105");
               if(this.heroModel.isRole)
               {
                  _loc4_ += Globalization.getString("hero.107");
               }
               else
               {
                  _loc4_ += Globalization.getString("hero.106");
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc4_,
                  "textFormat":TextFormatLib.red_12px
               });
            }
            else
            {
               _loc5_ = new RequestSendGoldADT();
               _loc6_ = MainData.getInstance().userData.getAddGoodwillValue();
               _loc7_ = MainData.getInstance().userData.getAddGoodwillCostGold();
               if(MainData.getInstance().userData.fressSendGoldLeftTime > 0 || MainData.getInstance().userData.canSendGoldLeftTime > 0)
               {
                  if(_loc7_ <= MainData.getInstance().userData.gold_num)
                  {
                     _loc5_.hid = this.heroModel.hid;
                     _loc5_.goldNum = _loc7_;
                     _loc5_.goodWillValue = _loc6_;
                     AppFacade.instance.sendNotification(NoticeConst.REQUEST_ADD_GOOD_WILL_BY_GOLD,_loc5_);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("hero.109"),
                        "textFormat":TextFormatLib.red_12px
                     });
                  }
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("hero.120"),
                     "textFormat":TextFormatLib.red_12px
                  });
               }
            }
         }
         this.close();
      }
   }
}

