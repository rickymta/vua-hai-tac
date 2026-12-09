package warena.MVC.view.component.topListUI
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import warena.MVC.model.ArenaMainDataProxy;
   
   public class ArenaLuckListWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ArenaLuckListWindow";
      
      private var currentList:Vector.<ArenaLastTimeLuckListItem>;
      
      private var lastList:Vector.<ArenaLuckListItemUI>;
      
      public var skin0:UISkin;
      
      public var skin1:UISkin;
      
      public var skin2:UISkin;
      
      public var skin3:UISkin;
      
      public var skin4:UISkin;
      
      public var skin5:UISkin;
      
      public var skin6:UISkin;
      
      public var skin7:UISkin;
      
      public var skin8:UISkin;
      
      public var skin9:UISkin;
      
      public var skin10:UISkin;
      
      public var skin11:UISkin;
      
      public var skin12:UISkin;
      
      public var mingciLabelLeft:Label;
      
      public var xingMingLabelLeft:Label;
      
      public var jinBiLabelLeft:Label;
      
      public var skin20:UISkin;
      
      public var skin21:UISkin;
      
      public var skin22:UISkin;
      
      public var skin23:UISkin;
      
      public var skin24:UISkin;
      
      public var skin25:UISkin;
      
      public var skin26:UISkin;
      
      public var skin27:UISkin;
      
      public var skin28:UISkin;
      
      public var skin29:UISkin;
      
      public var skin30:UISkin;
      
      public var skin31:UISkin;
      
      public var skin32:UISkin;
      
      public var mingciLabelRight:Label;
      
      public var xingMingLabelRight:Label;
      
      public var jinBiLabelRight:Label;
      
      public var exitBtn:Button;
      
      public var labelSkinLeft:UISkin;
      
      public var shangLunXingYunWanjia:Label;
      
      public var labelSkinRight:UISkin;
      
      public var benLunXingYunWanjia:Label;
      
      public var tip1:Label;
      
      public var tip2:Label;
      
      private const _windth:uint = 410;
      
      private const _height:uint = 500;
      
      public function ArenaLuckListWindow()
      {
         var _loc1_:ArenaLuckListItemUI = null;
         super(this._windth,this._height);
         this.currentList = new Vector.<ArenaLastTimeLuckListItem>();
         this.lastList = new Vector.<ArenaLuckListItemUI>();
         this.allowDrag = false;
         this.isLive = false;
         this.title = Globalization.getString("worldarena.4");
         this.skin0 = UIManager.getUISkin("group_bg");
         this.skin0.x = 10;
         this.skin0.y = 35;
         this.skin0.width = 225;
         this.skin0.height = 350;
         this.addChild(this.skin0);
         this.skin1 = UIManager.getUISkin("text_bg");
         this.skin1.x = 21;
         this.skin1.y = 100;
         this.skin1.width = 203;
         this.skin1.height = 25;
         this.addChild(this.skin1);
         this.skin2 = UIManager.getUISkin("text_bg");
         this.skin2.x = 21;
         this.skin2.y = 128;
         this.skin2.width = 203;
         this.skin2.height = 25;
         this.addChild(this.skin2);
         this.skin3 = UIManager.getUISkin("text_bg");
         this.skin3.x = 21;
         this.skin3.y = 156;
         this.skin3.width = 203;
         this.skin3.height = 25;
         this.addChild(this.skin3);
         this.skin4 = UIManager.getUISkin("text_bg");
         this.skin4.x = 21;
         this.skin4.y = 184;
         this.skin4.width = 203;
         this.skin4.height = 25;
         this.addChild(this.skin4);
         this.skin5 = UIManager.getUISkin("text_bg");
         this.skin5.x = 21;
         this.skin5.y = 212;
         this.skin5.width = 203;
         this.skin5.height = 25;
         this.addChild(this.skin5);
         this.skin6 = UIManager.getUISkin("text_bg");
         this.skin6.x = 22;
         this.skin6.y = 240;
         this.skin6.width = 203;
         this.skin6.height = 25;
         this.addChild(this.skin6);
         this.skin7 = UIManager.getUISkin("text_bg");
         this.skin7.x = 21;
         this.skin7.y = 268;
         this.skin7.width = 203;
         this.skin7.height = 25;
         this.addChild(this.skin7);
         this.skin8 = UIManager.getUISkin("text_bg");
         this.skin8.x = 21;
         this.skin8.y = 296;
         this.skin8.width = 203;
         this.skin8.height = 25;
         this.addChild(this.skin8);
         this.skin9 = UIManager.getUISkin("text_bg");
         this.skin9.x = 21;
         this.skin9.y = 324;
         this.skin9.width = 203;
         this.skin9.height = 25;
         this.addChild(this.skin9);
         this.skin10 = UIManager.getUISkin("text_bg");
         this.skin10.x = 21;
         this.skin10.y = 352;
         this.skin10.width = 203;
         this.skin10.height = 25;
         this.addChild(this.skin10);
         this.skin11 = UIManager.getUISkin("split_vertical");
         this.skin11.x = 56;
         this.skin11.y = 75;
         this.skin11.width = 2;
         this.skin11.height = 300;
         this.addChild(this.skin11);
         this.skin12 = UIManager.getUISkin("split_vertical");
         this.skin12.x = 183;
         this.skin12.y = 75;
         this.skin12.width = 2;
         this.skin12.height = 300;
         this.addChild(this.skin12);
         this.mingciLabelLeft = new Label(Globalization.getString("arena.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.mingciLabelLeft.x = 25;
         this.mingciLabelLeft.y = 77;
         this.addChild(this.mingciLabelLeft);
         this.xingMingLabelLeft = new Label(Globalization.getString("arena.31"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.xingMingLabelLeft.x = 107;
         this.xingMingLabelLeft.y = 77;
         this.addChild(this.xingMingLabelLeft);
         this.jinBiLabelLeft = new Label(Globalization.getString("worldarena.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.jinBiLabelLeft.x = 187;
         this.jinBiLabelLeft.y = 77;
         this.addChild(this.jinBiLabelLeft);
         this.skin20 = UIManager.getUISkin("group_bg");
         this.skin20.x = 240;
         this.skin20.y = 35;
         this.skin20.width = 155;
         this.skin20.height = 350;
         this.addChild(this.skin20);
         this.skin21 = UIManager.getUISkin("text_bg_2");
         this.skin21.x = 251;
         this.skin21.y = 100;
         this.skin21.width = 142;
         this.skin21.height = 25;
         this.addChild(this.skin21);
         this.skin22 = UIManager.getUISkin("text_bg_2");
         this.skin22.x = 251;
         this.skin22.y = 128;
         this.skin22.width = 142;
         this.skin22.height = 25;
         this.addChild(this.skin22);
         this.skin23 = UIManager.getUISkin("text_bg_2");
         this.skin23.x = 251;
         this.skin23.y = 156;
         this.skin23.width = 142;
         this.skin23.height = 25;
         this.addChild(this.skin23);
         this.skin24 = UIManager.getUISkin("text_bg_2");
         this.skin24.x = 251;
         this.skin24.y = 184;
         this.skin24.width = 142;
         this.skin24.height = 25;
         this.addChild(this.skin24);
         this.skin25 = UIManager.getUISkin("text_bg_2");
         this.skin25.x = 251;
         this.skin25.y = 212;
         this.skin25.width = 142;
         this.skin25.height = 25;
         this.addChild(this.skin25);
         this.skin26 = UIManager.getUISkin("text_bg_2");
         this.skin26.x = 251;
         this.skin26.y = 240;
         this.skin26.width = 142;
         this.skin26.height = 25;
         this.addChild(this.skin26);
         this.skin27 = UIManager.getUISkin("text_bg_2");
         this.skin27.x = 251;
         this.skin27.y = 268;
         this.skin27.width = 142;
         this.skin27.height = 25;
         this.addChild(this.skin27);
         this.skin28 = UIManager.getUISkin("text_bg_2");
         this.skin28.x = 251;
         this.skin28.y = 296;
         this.skin28.width = 142;
         this.skin28.height = 25;
         this.addChild(this.skin28);
         this.skin29 = UIManager.getUISkin("text_bg_2");
         this.skin29.x = 251;
         this.skin29.y = 324;
         this.skin29.width = 142;
         this.skin29.height = 25;
         this.addChild(this.skin29);
         this.skin30 = UIManager.getUISkin("text_bg_2");
         this.skin30.x = 251;
         this.skin30.y = 352;
         this.skin30.width = 142;
         this.skin30.height = 25;
         this.addChild(this.skin30);
         this.skin31 = UIManager.getUISkin("split_vertical");
         this.skin31.x = 320;
         this.skin31.y = 74;
         this.skin31.width = 2;
         this.skin31.height = 300;
         this.addChild(this.skin31);
         this.mingciLabelRight = new Label(Globalization.getString("arena.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.mingciLabelRight.x = 269;
         this.mingciLabelRight.y = 76;
         this.addChild(this.mingciLabelRight);
         this.jinBiLabelRight = new Label(Globalization.getString("worldarena.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.jinBiLabelRight.x = 345;
         this.jinBiLabelRight.y = 76;
         this.addChild(this.jinBiLabelRight);
         this.labelSkinLeft = UIManager.getUISkin("descBorder");
         this.labelSkinLeft.x = 53;
         this.labelSkinLeft.y = 46;
         this.labelSkinLeft.width = 138;
         this.labelSkinLeft.height = 20;
         this.addChild(this.labelSkinLeft);
         this.shangLunXingYunWanjia = new Label(Globalization.getString("worldarena.5"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.shangLunXingYunWanjia.x = 82;
         this.shangLunXingYunWanjia.y = 47;
         this.addChild(this.shangLunXingYunWanjia);
         this.labelSkinRight = UIManager.getUISkin("descBorder");
         this.labelSkinRight.x = 250;
         this.labelSkinRight.y = 46;
         this.labelSkinRight.width = 138;
         this.labelSkinRight.height = 20;
         this.addChild(this.labelSkinRight);
         this.benLunXingYunWanjia = new Label(Globalization.getString("worldarena.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.benLunXingYunWanjia.x = 282;
         this.benLunXingYunWanjia.y = 47;
         this.addChild(this.benLunXingYunWanjia);
         this.tip1 = new Label("※" + Globalization.getString("warena.44"),TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.tip1.x = 16;
         this.tip1.y = 391;
         this.addChild(this.tip1);
         this.tip1.height = 25;
         this.tip2 = new Label("",TextFormatLib.format_0x00A8FF_12px,[FilterLib.glow_0x272727]);
         this.tip2.x = 16;
         this.tip2.y = 410;
         this.tip2.wordWrap = true;
         this.tip2.multiline = true;
         this.addChild(this.tip2);
         this.tip2.height = 50;
         this.tip2.width = 350;
         this.tip2.htmlText = Globalization.getString("warena.45");
         var _loc2_:int = 0;
         while(_loc2_ < 10)
         {
            _loc1_ = new ArenaLuckListItemUI();
            this.lastList.push(_loc1_);
            this.addChild(_loc1_);
            _loc1_.x = this["skin" + (1 + _loc2_)].x + 7;
            _loc1_.y = this["skin" + (1 + _loc2_)].y + 5;
            _loc2_++;
         }
         var _loc3_:int = 0;
         while(_loc3_ < 10)
         {
            _loc1_ = new ArenaLastTimeLuckListItem();
            this.currentList.push(_loc1_);
            this.addChild(_loc1_);
            _loc1_.x = this["skin" + (21 + _loc3_)].x + 7;
            _loc1_.y = this["skin" + (21 + _loc3_)].y + 5;
            _loc3_++;
         }
         this.exitBtn = new Button(Globalization.getString("Globalization.37"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.exitBtn.x = 159;
         this.exitBtn.y = 460;
         this.exitBtn.width = 64;
         this.exitBtn.height = 20;
         this.exitBtn.setTextOffset(0,-2);
         this.addChild(this.exitBtn);
         this.exitBtn.addEventListener(MouseEvent.CLICK,this.onExitButtonClick);
      }
      
      protected function onExitButtonClick(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(NAME))
         {
            PopUpCenter.removePopUp(NAME);
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.update();
      }
      
      override public function dispose() : void
      {
      }
      
      public function update() : void
      {
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         var _loc2_:int = int(this.lastList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc1_.luckList.lastList.length > _loc3_ && _loc1_.luckList.lastList[_loc3_].uid > 0)
            {
               this.lastList[_loc3_].data = _loc1_.luckList.lastList[_loc3_];
            }
            else
            {
               this.lastList[_loc3_].reset();
            }
            _loc3_++;
         }
         _loc2_ = int(this.currentList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(_loc1_.luckList.currentList.length > _loc4_)
            {
               this.currentList[_loc4_].data = _loc1_.luckList.currentList[_loc4_];
            }
            else
            {
               this.currentList[_loc4_].reset();
            }
            _loc4_++;
         }
      }
   }
}

