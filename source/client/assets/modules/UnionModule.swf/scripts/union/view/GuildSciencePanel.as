package union.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.Environment;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.union.proxys.GuildInfoProxy;
   import game.modules.union.proxys.GuildScience;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mx.utils.StringUtil;
   import union.mediators.GuildScienceMediator;
   import union.view.component.InfoBG;
   import util.Globalization;
   
   public class GuildSciencePanel extends UISprite
   {
      
      public static const UP_BANQUET:String = "upBanquet";
      
      public static const DEV_SCIENCE:String = "devScience";
      
      public static const SETDEFAULT_TECH:String = "setDefaultTech";
      
      private var scienceMap:Dictionary;
      
      private var _selectID:int;
      
      private var _defaultID:int;
      
      private var _scienceLevel:int;
      
      private var _isNone:Boolean;
      
      private var _rewardPoint:Number;
      
      private var conditionTF:Label;
      
      private var descTxt:Label;
      
      private var scienceList:Array;
      
      private var textList:Array;
      
      private var selIcon:Icon;
      
      private var scienceName:Label;
      
      private var pb:ProgressBar;
      
      private var devBtn:Button;
      
      private var defaultDevBtn:Button;
      
      private var labText:Label;
      
      private var reward:Label;
      
      private var selectBj:UISkin;
      
      private var focusUI:UISkin;
      
      public function GuildSciencePanel()
      {
         var _loc12_:UISkin = null;
         var _loc13_:Icon = null;
         var _loc14_:Button = null;
         var _loc15_:Label = null;
         super();
         isLive = true;
         this.scienceMap = new Dictionary();
         this.scienceList = new Array();
         this.textList = new Array();
         var _loc1_:InfoBG = new InfoBG();
         _loc1_.x = 5;
         _loc1_.y = 5;
         _loc1_.setBGSize(655,225);
         _loc1_.setTitle(Globalization.getString("guildScience.0"));
         this.addChild(_loc1_);
         var _loc2_:InfoBG = new InfoBG();
         _loc2_.x = 5;
         _loc2_.y = 240;
         _loc2_.setBGSize(655,180);
         _loc2_.setTitle(Globalization.getString("guildScience.1"));
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg");
         _loc3_.x = 20;
         _loc3_.y = 38;
         _loc3_.width = 630;
         _loc3_.height = 85;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg");
         _loc4_.x = 20;
         _loc4_.y = 133;
         _loc4_.width = 630;
         _loc4_.height = 56;
         this.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("guildScience.4"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 40;
         _loc5_.y = 270;
         _loc5_.width = 120;
         this.addChild(_loc5_);
         this.defaultDevBtn = new Button(Globalization.getString("guildScience.5"),null,96);
         this.defaultDevBtn.x = 40;
         this.defaultDevBtn.y = 190;
         this.defaultDevBtn.addEventListener(MouseEvent.CLICK,this.clickDefaultDevHandler);
         this.addChild(this.defaultDevBtn);
         this.devBtn = new Button(Globalization.getString("guildScience.6"),null,70);
         this.devBtn.x = 160;
         this.devBtn.y = 190;
         this.devBtn.addEventListener(MouseEvent.CLICK,this.clickDevHandler);
         this.addChild(this.devBtn);
         this.conditionTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.conditionTF.x = 30;
         this.conditionTF.y = 132;
         this.addChild(this.conditionTF);
         this.reward = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.reward.x = 30;
         this.reward.y = 168;
         this.addChild(this.reward);
         this.descTxt = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.descTxt.x = 30;
         this.descTxt.y = 150;
         this.addChild(this.descTxt);
         this.scienceName = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.scienceName.x = 100;
         this.scienceName.y = 65;
         this.addChild(this.scienceName);
         this.pb = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),150);
         this.pb.x = 100;
         this.pb.y = 86;
         this.pb.updateProgressByVal(99999,99999);
         this.addChild(this.pb);
         var _loc6_:UISkin = UIManager.getUISkin("pro_bg_battle");
         _loc6_.x = 97;
         _loc6_.y = 83;
         _loc6_.width = 156;
         this.addChild(_loc6_);
         this.labText = new Label("99/99",TextFormatLib.format_verdana_0xffffff_9_center,[FilterLib.glow_0x272727_3px],false);
         this.labText.x = 97;
         this.labText.y = 81;
         this.labText.width = 156;
         this.labText.height = 15;
         this.addChild(this.labText);
         var _loc7_:UISkin = UIManager.getUISkin("formation_bg");
         _loc7_.x = 20;
         _loc7_.y = 45;
         _loc7_.width = 70;
         _loc7_.height = 70;
         this.addChild(_loc7_);
         this.selIcon = new Icon();
         this.selIcon.x = 20;
         this.selIcon.y = 45;
         this.addChild(this.selIcon);
         this.selectBj = UIManager.getUISkin("bj_2");
         this.focusUI = UIManager.getUISkin("focus_general");
         this.focusUI.setSize(70,70);
         var _loc8_:int = 260;
         var _loc9_:int = 0;
         while(_loc9_ < 5)
         {
            _loc12_ = UIManager.getUISkin("formation_bg");
            _loc12_.x = _loc8_;
            _loc12_.y = 45;
            _loc12_.width = 70;
            _loc12_.height = 70;
            this.addChild(_loc12_);
            _loc13_ = new Icon();
            _loc13_.buttonMode = true;
            _loc13_.x = _loc8_;
            _loc13_.y = 45;
            this.addChild(_loc13_);
            _loc13_.addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            _loc13_.addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            _loc8_ += 80;
            this.scienceList.push(_loc13_);
            _loc9_ += 1;
         }
         var _loc10_:int = 290;
         var _loc11_:int = 0;
         while(_loc11_ < 5)
         {
            _loc14_ = new Button("",null,30,UIManager.getMultiUISkin("btn_CD"));
            _loc14_.buttonMode = false;
            _loc14_.x = 40;
            _loc14_.y = _loc10_ + 3;
            this.addChild(_loc14_);
            _loc15_ = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
            _loc15_.x = 60;
            _loc15_.y = _loc10_;
            this.addChild(_loc15_);
            _loc10_ += 25;
            this.textList.push([_loc15_,_loc14_]);
            _loc11_ += 1;
         }
         AppFacade.instance.registerMediator(new GuildScienceMediator(this));
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         param1.currentTarget.removeChild(this.focusUI);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         param1.currentTarget.addChild(this.focusUI);
      }
      
      private function clickDevHandler(param1:MouseEvent) : void
      {
         if(this._selectID == GuildInfoProxy.SCIENCE_BANQUET_LEVEL)
         {
            if(this.scienceMap[this._selectID].level >= this._scienceLevel)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("science.9"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this._rewardPoint < GuildScience(this.scienceMap[this._selectID]).maxValue)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("science.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            dispatchEvent(new DataEvent(UP_BANQUET));
         }
         else
         {
            if(this._defaultID != GuildInfoProxy.SCIENCE_GUILDLEVEL && this.scienceMap[this._defaultID].level >= this._scienceLevel)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("science.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            dispatchEvent(new DataEvent(DEV_SCIENCE,false,false,this._selectID.toString()));
         }
      }
      
      private function clickDefaultDevHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(SETDEFAULT_TECH,false,false,this._selectID.toString()));
      }
      
      public function setGuildInfo(param1:int, param2:Array, param3:Number, param4:Boolean) : void
      {
         var _loc5_:GuildScience = null;
         var _loc6_:String = null;
         this._selectID = param1;
         this._isNone = param4;
         this._rewardPoint = param3;
         this.resetIconFilter();
         if(param1 != GuildInfoProxy.SCIENCE_BANQUET_LEVEL)
         {
            this._defaultID = param1;
         }
         for each(_loc5_ in param2)
         {
            _loc6_ = "";
            if(_loc5_.id == param1)
            {
               _loc6_ = Globalization.getString("guildScience.7");
               this.selectBj.parent && this.selectBj.parent.removeChild(this.selectBj);
               this.selectBj.x = this.scienceList[_loc5_.id - 1].x + 50;
               this.selectBj.y = this.scienceList[_loc5_.id - 1].y;
               addChild(this.selectBj);
            }
            _loc6_ += _loc5_.name + "Lv." + _loc5_.level;
            this.scienceList[_loc5_.id - 1].setData(UrlManager.getGuildScienceIcon(_loc5_.icon));
            this.scienceList[_loc5_.id - 1].setToolTip(_loc6_);
            this.scienceList[_loc5_.id - 1].name = _loc5_.id;
            this.scienceList[_loc5_.id - 1].addEventListener(MouseEvent.CLICK,this.selectedIconHandler);
            this.scienceMap[_loc5_.id] = _loc5_;
            if(this._selectID == _loc5_.id)
            {
               this.setDetailInfo(_loc5_);
               this.scienceList[_loc5_.id - 1].filters = [FilterLib.glow_Ora];
            }
         }
         this._scienceLevel = this.scienceMap[GuildInfoProxy.SCIENCE_GUILDLEVEL].level;
         this.defaultDevBtn.visible = !param4;
         this.reward.text = StringUtil.substitute(Globalization.getString("guildScience.8"),param3.toString());
      }
      
      public function setDetailInfo(param1:GuildScience) : void
      {
         this.selIcon.clear();
         this.selIcon.setData(UrlManager.getGuildScienceIcon(param1.icon));
         this.scienceName.text = "Lv." + param1.level + " " + param1.name;
         this.descTxt.text = param1.desc;
         if(this._selectID == GuildInfoProxy.SCIENCE_BANQUET_LEVEL)
         {
            this.devBtn.text = Globalization.getString("guildScience.9");
            this.reward.visible = true;
            this.defaultDevBtn.enabled = false;
            this.devBtn.enabled = !this._isNone;
         }
         else
         {
            this.devBtn.text = Globalization.getString("guildScience.10");
            this.reward.visible = false;
            this.defaultDevBtn.enabled = true;
            this.devBtn.enabled = true;
         }
         if(param1.level == Environment.GUILD_MAX_LEVEL)
         {
            this.labText.text = "MAX";
            this.pb.updateProgressByVal(0,100);
         }
         else
         {
            this.pb.updateProgressByVal(param1.value,param1.maxValue);
            this.labText.text = param1.value + "/" + param1.maxValue;
         }
         if(this._selectID == GuildInfoProxy.SCIENCE_GUILDLEVEL && param1.level == Environment.GUILD_MAX_LEVEL)
         {
            this.conditionTF.text = Globalization.getString("guildScience.11");
         }
         else if(param1.level >= this._scienceLevel && this._selectID != GuildInfoProxy.SCIENCE_GUILDLEVEL)
         {
            this.conditionTF.text = StringUtil.substitute(Globalization.getString("guildScience.12"),param1.name);
         }
         else if(param1.id == GuildInfoProxy.SCIENCE_BANQUET_LEVEL)
         {
            this.conditionTF.text = StringUtil.substitute(Globalization.getString("guildScience.13"),param1.name,int(param1.level + 1),param1.maxValue,param1.value);
         }
         else
         {
            this.conditionTF.text = StringUtil.substitute(Globalization.getString("guildScience.14"),param1.name,int(param1.level + 1),param1.maxValue,param1.value);
         }
      }
      
      private function updateBtnDevState() : void
      {
         if(this._defaultID == GuildInfoProxy.SCIENCE_GUILDLEVEL && this._scienceLevel == Environment.GUILD_MAX_LEVEL)
         {
            this.devBtn.enabled = false;
         }
         else if(this.scienceMap[this._defaultID].level >= this._scienceLevel && this._selectID != GuildInfoProxy.SCIENCE_GUILDLEVEL)
         {
            this.devBtn.enabled = false;
         }
         else
         {
            this.devBtn.enabled = true;
         }
      }
      
      private function selectedIconHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.resetIconFilter();
         param1.currentTarget.filters = [FilterLib.glow_Ora];
         this._selectID = int(param1.currentTarget.name);
         this.setDetailInfo(this.scienceMap[this._selectID]);
      }
      
      private function resetIconFilter() : void
      {
         var _loc1_:int = int(this.scienceList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.scienceList[_loc2_].filters = [];
            _loc2_ += 1;
         }
      }
      
      public function setGuildContributeInfo(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc2_:Array = param1 as Array;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < this.textList.length)
         {
            this.textList[_loc4_][0].visible = false;
            this.textList[_loc4_][1].visible = false;
            _loc4_ += 1;
         }
         for each(_loc5_ in _loc2_)
         {
            this.textList[_loc3_][0].visible = true;
            this.textList[_loc3_][1].visible = true;
            this.textList[_loc3_][0].htmlText = _loc5_;
            if(++_loc3_ > 5)
            {
               break;
            }
         }
      }
   }
}

