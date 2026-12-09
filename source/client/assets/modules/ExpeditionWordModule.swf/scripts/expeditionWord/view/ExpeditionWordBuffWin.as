package expeditionWord.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExpeditionWordBuffWin extends PopUpWindow
   {
      
      public static const NAME:String = "ExpeditionWordBuffWin";
      
      private var _heroList:UIBox;
      
      private var _buffList:UIBox;
      
      public var refreshBtn:Button;
      
      public var hero:Array = [];
      
      public var heroId:int;
      
      public var heros:Object;
      
      private var costGold:Label;
      
      private var costGoldNum:int;
      
      private var hasStarNum:int;
      
      private var buyTimesTxt:Label;
      
      private var buyTimes:int;
      
      private var isFirst:Boolean = true;
      
      public function ExpeditionWordBuffWin()
      {
         super(752,426);
         setTitleImageData(UIManager.getUISkin("expeditionTitile").bitmapData,-12);
         var _loc1_:UISkin = addChild(UIManager.getUISkin("pane_bg")) as UISkin;
         _loc1_.x = 15;
         _loc1_.y = 35;
         _loc1_.setSize(205,380);
         var _loc2_:Label = addChild(new Label(Globalization.getString("preciouseInherit.7"),TextFormatLib.format_0xebce82_12px)) as Label;
         _loc2_.x = 45;
         _loc2_.y = 37;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.width = 102;
         _loc2_.height = 20;
         this._heroList = addChild(new UIBox()) as UIBox;
         this._heroList.lineMaxChildrenNumber = 1;
         this._heroList.rowMaxChildrenNumber = 5;
         this._heroList.leftSpace = 9;
         this._heroList.lineSpace = -3;
         this._heroList.x = 8;
         this._heroList.y = 55;
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.x = 227;
         _loc3_.y = 35;
         _loc3_.setSize(514,380);
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg");
         _loc4_.x = 290;
         _loc4_.y = 60;
         _loc4_.setSize(393,48);
         addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("expeditionWorld.9"),TextFormatLib.format_0xFFB932_16px);
         _loc5_.x = 340;
         _loc5_.y = 75;
         addChild(_loc5_);
         this._buffList = addChild(new UIBox()) as UIBox;
         this._buffList.lineMaxChildrenNumber = 3;
         this._buffList.rowMaxChildrenNumber = 1;
         this._buffList.leftSpace = 9;
         this._buffList.topSpace = 0;
         this._buffList.lineSpace = 0;
         this._buffList.rowSpace = -5;
         this._buffList.x = 213;
         this._buffList.y = 100;
         this.buyTimesTxt = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.buyTimesTxt.x = 438;
         this.buyTimesTxt.y = 340;
         addChild(this.buyTimesTxt);
         this.refreshBtn = new Button(Globalization.getString("expeditionWorld.10"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         this.refreshBtn.x = 442;
         this.refreshBtn.y = 360;
         addChild(this.refreshBtn);
         this.refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
         var _loc6_:UISkin = UIManager.getUISkin("gold");
         _loc6_.x = 458;
         _loc6_.y = 392;
         addChild(_loc6_);
         this.costGold = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         this.costGold.x = 478;
         this.costGold.y = 390;
         addChild(this.costGold);
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var event:MouseEvent = param1;
         if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_STRENGTH_WORLD_REFRESHBUFF))
         {
            _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
            {
               var pop:ConfirmSwitchShowWindow = null;
               var dt:Array = null;
               var _check:Function = null;
               var popTXT:String = param1;
               var note:String = param2;
               var node:int = param3;
               var onlyName:String = param4;
               _check = function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               };
               pop = PopUpCenter.confirmSwitchShowWin(Core.guideView,onlyName,popTXT,compositionFun,null,0,false);
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            };
            _confirmPOP(StringUtil.substitute(Globalization.getString("expeditionWorld.11"),this.costGoldNum),NoticeConst.CS_STRONG_WORLD_UPDATEBUFF,CloseNoticeFuncNode.NODE_STRENGTH_WORLD_REFRESHBUFF,"NODE_STRENGTH_WORLD_REFRESHBUFF");
         }
         else
         {
            this.compositionFun();
         }
      }
      
      private function compositionFun() : void
      {
         if(MainData.getInstance().userData.gold_num < this.costGoldNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.buyTimes < 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_UPDATEBUFF,this.costGoldNum);
      }
      
      public function updateData(param1:Object, param2:int = 0, param3:int = 0) : void
      {
         var _loc5_:* = undefined;
         var _loc6_:HeroIcon = null;
         this.heros = param1.heros;
         this.heroId = param2;
         var _loc4_:int = param2;
         this.hasStarNum = param1.stars;
         while(this._heroList.numChildren > 0)
         {
            this._heroList.removeChildAt(0);
         }
         for(_loc5_ in param1.heros)
         {
            _loc6_ = new HeroIcon();
            if(param1.heros[_loc5_].hid == _loc4_)
            {
               _loc6_.setHeroData(param1.heros[_loc5_],true);
               _loc6_.selectbg.visible = true;
            }
            else
            {
               _loc6_.setHeroData(param1.heros[_loc5_]);
               _loc6_.selectbg.visible = false;
            }
            _loc6_.addEventListener(MouseEvent.CLICK,this.stHandler);
            this.hero.push(_loc6_);
            this._heroList.addChild(_loc6_);
         }
         this.setBuff(param1.buffers,param3);
      }
      
      public function updateBuffData(param1:Object) : void
      {
         this.hasStarNum = param1.stars;
         this.buyTimes = param1.refresh;
         this.buyTimesTxt.text = StringUtil.substitute(Globalization.getString("expeditionWorld.14"),param1.refresh);
         this.setBuff(param1.buffers);
      }
      
      public function setBuff(param1:Object, param2:int = 0) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:HeroBuffWin = null;
         while(this._buffList.numChildren > 0)
         {
            this._buffList.removeChildAt(0);
         }
         for(_loc3_ in param1)
         {
            _loc4_ = new HeroBuffWin();
            _loc4_.setBuffData(_loc3_,param1[_loc3_],param2);
            _loc4_.jiachengBtn.addEventListener(MouseEvent.CLICK,this.jiachengHandler);
            this._buffList.addChild(_loc4_);
         }
      }
      
      private function jiachengHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = HeroBuffWin(param1.currentTarget.parent).buffArr;
         if(this.hasStarNum < int(_loc2_[4]))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.15"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(int(_loc2_[1]) == 1)
         {
            if(this.heroId == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.16"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(int(_loc2_[2]) == 90 && this.heros[this.heroId].currHp == this.heros[this.heroId].maxHp)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(int(_loc2_[2]) == 90 && this.heros[this.heroId].currHp == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(int(_loc2_[2]) == 99 && this.heros[this.heroId].currHp > 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.19"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_ADDBUFF,{
               "buffid":_loc2_,
               "hero":this.heroId
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_ADDBUFF,{
               "buffid":_loc2_,
               "hero":0
            });
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:XML = null;
         var _loc4_:HeroIcon = null;
         this.heros = param1.heros;
         while(this._heroList.numChildren > 0)
         {
            this._heroList.removeChildAt(0);
         }
         for(_loc2_ in param1.heros)
         {
            _loc4_ = new HeroIcon();
            _loc4_.setHeroData(param1.heros[_loc2_]);
            _loc4_.addEventListener(MouseEvent.CLICK,this.stHandler);
            this.hero.push(_loc4_);
            this._heroList.addChild(_loc4_);
         }
         _loc3_ = XmlManager.strongWorldXml.children()[0];
         this.costGold.text = String(_loc3_.@refreshBuffCost);
         this.costGoldNum = int(_loc3_.@refreshBuffCost);
         this.hasStarNum = param1.stars;
         this.buyTimes = param1.refresh;
         this.buyTimesTxt.text = StringUtil.substitute(Globalization.getString("expeditionWorld.14"),param1.refresh);
         this.setBuff(param1.buffers);
      }
      
      private function stHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.hero.length)
         {
            HeroIcon(this.hero[_loc2_]).selectbg.visible = false;
            _loc2_++;
         }
         HeroIcon(param1.currentTarget).selectbg.visible = true;
         this.heroId = HeroIcon(param1.currentTarget).heroId;
      }
      
      override public function close() : void
      {
         super.close();
         if(this.isFirst)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_STRONG_WORLD_RETURN);
            this.isFirst = false;
         }
      }
   }
}

