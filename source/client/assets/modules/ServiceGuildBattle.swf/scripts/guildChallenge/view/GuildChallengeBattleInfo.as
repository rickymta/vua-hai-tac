package guildChallenge.view
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import guildChallenge.proxy.GuildChallengeProxy;
   import guildChallenge.proxy.GuildFightInfo;
   import guildChallenge.view.ui.ButtonLine;
   import guildChallenge.view.ui.ChampionSprite;
   import guildChallenge.view.ui.Line;
   import guildChallenge.view.ui.LineSprite;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.resources.ResourceManager;
   import util.createLabel;
   
   public class GuildChallengeBattleInfo extends UISprite
   {
      
      public var ui32Box:UIBox;
      
      public var ui16Box:UIBox;
      
      public var ui8Box:UIBox;
      
      public var ui4Box:UIBox;
      
      private var box_16:Array;
      
      private var box_8:Array;
      
      private var box_4:Array;
      
      private var box_2:Array;
      
      private var champSP:ChampionSprite;
      
      private var btn_flower:ImgButton;
      
      public var txt_state:Label;
      
      public function GuildChallengeBattleInfo()
      {
         super();
         this.box_16 = [];
         this.box_8 = [];
         this.box_4 = [];
         this.box_2 = [];
         var _loc1_:Number = 0;
         this.ui16Box = this.createUIBox(2,10,8,678,_loc1_,0);
         _loc1_ = this.ui16Box.x + 112;
         this.ui8Box = this.createUIBox(2,126,4,538,_loc1_,58);
         _loc1_ = this.ui8Box.x + 36;
         this.ui4Box = this.createUIBox(2,284,2,476,_loc1_,137);
         this.initBox(this.ui16Box,this.ui8Box,this.ui4Box);
         var _loc2_:Line = new ButtonLine(162,1,2,Line.DOWN,2,true);
         _loc2_.x = _loc1_ + 26;
         _loc2_.y = 291;
         addChild(_loc2_);
         _loc2_.addEventListener(ButtonLine.CHEER_Guild,this.cheerHandler);
         _loc2_.addEventListener(ButtonLine.LOOK_Guild_FIGHTINFO,this.lookGuildFightInfoHandler);
         var _loc3_:Line = new ButtonLine(162,1,2,Line.DOWN,2,true);
         _loc3_.scaleX = -1;
         _loc3_.x = _loc1_ + 497;
         _loc3_.y = 291;
         addChild(_loc3_);
         _loc3_.addEventListener(ButtonLine.CHEER_Guild,this.cheerHandler);
         _loc3_.addEventListener(ButtonLine.LOOK_Guild_FIGHTINFO,this.lookGuildFightInfoHandler);
         this.box_2 = [_loc2_,_loc3_];
         this.btn_flower = new ImgButton(UIManager.getMultiUISkin("btnThrowFlower"));
         this.btn_flower.x = 400;
         this.btn_flower.y = 350;
         this.btn_flower.visible = false;
         addChild(this.btn_flower);
         this.champSP = new ChampionSprite();
         this.champSP.x = 350;
         this.champSP.y = 200;
         addChild(this.champSP);
         this.txt_state = createLabel("",223,377,372,this,"center",TextFormatLib.format_0xffb932_14px_verdana,[FilterLib.glow_0x272727]);
         this.txt_state.visible = false;
         this.btn_flower.addEventListener(MouseEvent.CLICK,this.cheerChampHandler);
      }
      
      private function cheerChampHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(ButtonLine.CHEER_Guild,false,false,0 + "_" + 1));
      }
      
      private function initBox(param1:UIBox, param2:UIBox, param3:UIBox) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Line = null;
         var _loc4_:int = 0;
         while(_loc4_ < 16)
         {
            _loc5_ = _loc4_ < 8 ? 1 : -1;
            _loc6_ = _loc4_ % 2 == 0 ? Line.DOWN : Line.UP;
            _loc7_ = new LineSprite(100,26,30,48,2,_loc6_);
            _loc7_.scaleX = _loc5_;
            param1.addChild(_loc7_);
            this.box_16.push(_loc7_);
            if(_loc4_ < 4 || _loc4_ > 7 && _loc4_ < 12)
            {
               _loc7_ = new ButtonLine(40,86,2,_loc6_,8);
               _loc7_.scaleX = _loc5_;
               param2.addChild(_loc7_);
               this.box_8.push(_loc7_);
               if(_loc4_ < 2 || _loc4_ > 7 && _loc4_ < 10)
               {
                  _loc7_ = new ButtonLine(30,166,2,_loc6_,4);
                  _loc7_.scaleX = _loc5_;
                  param3.addChild(_loc7_);
                  this.box_4.push(_loc7_);
               }
            }
            _loc4_++;
         }
      }
      
      private function lookGuildFightInfoHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = ButtonLine(param1.target).rank;
         var _loc3_:int = int(this["box_" + _loc2_].indexOf(param1.target));
         dispatchEvent(new DataEvent(ButtonLine.LOOK_Guild_FIGHTINFO,false,false,_loc3_ + "_" + _loc2_));
      }
      
      private function cheerHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = ButtonLine(param1.target).rank;
         var _loc3_:int = int(this["box_" + _loc2_].indexOf(param1.target));
         dispatchEvent(new DataEvent(ButtonLine.CHEER_Guild,false,false,_loc3_ + "_" + _loc2_));
      }
      
      private function createUIBox(param1:int, param2:Number, param3:int, param4:Number, param5:Number, param6:Number) : UIBox
      {
         var _loc7_:UIBox = new UIBox();
         _loc7_.type = UIBox.STYLE_ROW_STYLE;
         _loc7_.rowSpace = 3;
         _loc7_.lineMaxChildrenNumber = param1;
         _loc7_.lineSpace = param2;
         _loc7_.rowMaxChildrenNumber = param3;
         _loc7_.rowSpace = param4;
         _loc7_.x = param5;
         _loc7_.y = param6;
         _loc7_.addEventListener(ButtonLine.CHEER_Guild,this.cheerHandler);
         _loc7_.addEventListener(ButtonLine.LOOK_Guild_FIGHTINFO,this.lookGuildFightInfoHandler);
         return addChild(_loc7_) as UIBox;
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         var _loc6_:String = null;
         this.resetBoxInfo();
         var _loc3_:GuildChallengeProxy = AppFacade.instance.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         var _loc4_:Boolean = !_loc3_.checkTimeInStartPK();
         var _loc5_:Boolean = false;
         this.checkFreshData(this.box_16,param1["info_16"],-1,null,true);
         _loc5_ = param2 <= 8 || param2 == 16 && _loc3_.checkTimeInCurRankStartPK(8);
         this.checkFreshData(this.box_8,param1["info_8"],16,this.ui16Box,false,_loc5_);
         _loc5_ = param2 <= 4 || param2 == 8 && _loc3_.checkTimeInCurRankStartPK(4);
         this.checkFreshData(this.box_4,param1["info_4"],8,this.ui8Box,false,_loc5_);
         _loc5_ = param2 <= 2 || param2 == 4 && _loc3_.checkTimeInCurRankStartPK(2);
         this.checkFreshData(this.box_2,param1["info_2"],4,this.ui4Box,false,_loc5_);
         this.updateBoxStateByRank(param2 / 2,_loc4_);
         if(param1["info_1"].length > 0)
         {
            this.setChampion(param1["info_1"]);
            this.btn_flower.visible = false;
            this.txt_state.visible = true;
         }
         else
         {
            this.btn_flower.visible = param2 == 2 && _loc4_;
            if(param2 == 2)
            {
               this.txt_state.visible = !_loc4_;
            }
         }
         if(param2 <= 1 || param2 == 2 && _loc3_.checkTimeInCurRankStartPK(1))
         {
            _loc6_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            this.txt_state.htmlText = "<b>" + _loc6_ + "</b>";
            this.txt_state.visible = true;
         }
      }
      
      private function setChampion(param1:Array) : void
      {
         if(this.box_2[0].name == param1[0].guild_id + "_" + param1[0].server_id)
         {
            this.box_2[0].updateState(Line.WIN);
         }
         else
         {
            this.box_2[1].updateState(Line.WIN);
         }
         this.champSP.setData(param1[0]);
      }
      
      public function setStateData(param1:GuildFightInfo) : void
      {
         var _loc6_:Line = null;
         var _loc2_:int = 16 / param1.final_rank;
         var _loc3_:int = (param1.order - 1) / _loc2_;
         var _loc4_:int = Line.WIN;
         var _loc5_:int = param1.final_rank * 2;
         if(param1.final_rank == _loc5_ || param1.final_rank == 0)
         {
            _loc4_ = Line.LOSE;
         }
         switch(param1.final_rank)
         {
            case 8:
               _loc6_ = Line(this.ui16Box.getChildByName(param1.guild_id + "_" + param1.server_id));
               Line(this.box_8[_loc3_]).setData(param1);
               ButtonLine(this.box_8[_loc3_]).setSeeState(true);
               break;
            case 4:
               _loc6_ = Line(this.ui8Box.getChildByName(param1.guild_id + "_" + param1.server_id));
               Line(this.box_4[_loc3_]).setData(param1);
               ButtonLine(this.box_4[_loc3_]).setSeeState(true);
               break;
            case 2:
               _loc6_ = Line(this.ui4Box.getChildByName(param1.guild_id + "_" + param1.server_id));
               Line(this.box_2[_loc3_]).setData(param1);
               ButtonLine(this.box_2[_loc3_]).setSeeState(true);
               break;
            case 1:
               this.setChampion([param1]);
         }
         _loc6_ && _loc6_.updateState(_loc4_);
      }
      
      public function updateCheerInfo(param1:Array) : void
      {
         this.checkFreshData(this.box_8,param1,16);
      }
      
      public function updateBoxStateByRank(param1:int, param2:Boolean, param3:Boolean = false) : void
      {
         if(param1 <= 1)
         {
            this.btn_flower.visible = param2;
            param3 && (this.txt_state.visible = param3);
            return;
         }
         var _loc4_:Array = this["box_" + param1];
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            ButtonLine(_loc4_[_loc6_]).setCheer(param2);
            param3 && ButtonLine(_loc4_[_loc6_]).setSeeState(!param2);
            _loc6_++;
         }
      }
      
      private function checkFreshData(param1:Array, param2:Array, param3:int = -1, param4:UIBox = null, param5:Boolean = false, param6:Boolean = false) : void
      {
         var _loc10_:GuildFightInfo = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:Line = null;
         var _loc7_:int = int(param2.length);
         var _loc8_:int = int(param1.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            param1[_loc9_] is ButtonLine && ButtonLine(param1[_loc9_]).setSeeState(param6);
            _loc10_ = param2[_loc9_];
            if(_loc10_)
            {
               _loc11_ = 16 / _loc8_;
               _loc12_ = (_loc10_.order - 1) / _loc11_;
               if(!param1[_loc12_])
               {
                  return;
               }
               Line(param1[_loc12_]).setData(_loc10_);
               param5 && Line(param1[_loc12_]).addListener();
               if(param4)
               {
                  _loc13_ = Line.WIN;
                  _loc14_ = Line(param4.getChildByName(_loc10_.guild_id + "_" + _loc10_.server_id));
                  if(_loc10_.final_rank == param3 || _loc10_.final_rank == 0)
                  {
                     _loc13_ = Line.LOSE;
                  }
                  _loc14_ && _loc14_.updateState(_loc13_);
               }
            }
            _loc9_++;
         }
      }
      
      private function updateLoseMC(param1:Array, param2:int, param3:UIBox) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:LineSprite = null;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1[_loc5_];
            _loc7_ = param3.getChildByName(_loc6_.uid + "_" + _loc6_.server_id) as LineSprite;
            (_loc7_) && _loc7_.closeLoseMC();
            if(_loc6_.final_rank > param2)
            {
               _loc7_ && _loc7_.addLoseMC();
            }
            _loc5_++;
         }
      }
      
      public function resetBoxInfo() : void
      {
         this.clearData(this.box_16);
         this.clearData(this.box_8);
         this.clearData(this.box_4);
         this.clearData(this.box_2);
         this.champSP.clearInfo();
      }
      
      private function clearData(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            Line(param1[_loc3_]).clearInfo();
            _loc3_++;
         }
      }
   }
}

