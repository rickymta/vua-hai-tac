package challenge.mvc.view
{
   import challenge.mvc.proxy.UserFightInfo;
   import challenge.mvc.view.ui.ChampionSprite;
   import challenge.mvc.view.ui.Line;
   import challenge.mvc.view.ui.LineSprite;
   import challenge.mvc.view.ui.TwoLineSprite;
   import flash.display.MovieClip;
   import game.manager.AssetManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   
   public class ChallengeBattleUI extends UISprite
   {
      
      public var ui32Box:UIBox;
      
      public var ui16Box:UIBox;
      
      public var ui8Box:UIBox;
      
      public var ui4Box:UIBox;
      
      public var leftLine:Line;
      
      public var rightLine:Line;
      
      private var box_32:Array;
      
      private var box_16:Array;
      
      private var box_8:Array;
      
      private var box_4:Array;
      
      private var champSP:ChampionSprite;
      
      public function ChallengeBattleUI()
      {
         super();
         this.box_32 = [];
         this.box_16 = [];
         this.box_8 = [];
         this.box_4 = [];
         this.ui32Box = this.createUIBox(2,8,16,797,0,0);
         var _loc1_:Number = this.ui32Box.x + 108;
         this.ui16Box = this.createUIBox(2,66,8,672,_loc1_,27);
         _loc1_ = this.ui16Box.x + 21;
         this.ui8Box = this.createUIBox(2,72,4,381.5,_loc1_,27);
         _loc1_ = this.ui8Box.x + 138;
         this.ui4Box = this.createUIBox(2,297,2,349,_loc1_,138);
         this.initBox(this.ui32Box,this.ui16Box,this.ui8Box,this.ui4Box);
         this.leftLine = new Line(130,1,2,Line.DOWN,true);
         this.leftLine.x = this.ui4Box.x + 26;
         this.leftLine.y = 291;
         addChild(this.leftLine);
         this.rightLine = new Line(130,1,2,Line.DOWN,true);
         this.rightLine.x = this.ui4Box.x + 223;
         this.rightLine.y = 291;
         addChild(this.rightLine);
         this.champSP = new ChampionSprite();
         this.champSP.x = 404;
         this.champSP.y = 138;
         addChild(this.champSP);
      }
      
      private function initBox(param1:UIBox, param2:UIBox, param3:UIBox, param4:UIBox) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Line = null;
         var _loc5_:int = 0;
         while(_loc5_ < 32)
         {
            _loc6_ = _loc5_ < 16 ? 1 : -1;
            _loc7_ = _loc5_ % 2 == 0 ? Line.DOWN : Line.UP;
            _loc8_ = new LineSprite(84,26,24,26,2,_loc7_);
            _loc8_.scaleX = _loc6_;
            param1.addChild(_loc8_);
            this.box_32.push(_loc8_);
            if(_loc5_ < 8 || _loc5_ > 15 && _loc5_ < 24)
            {
               _loc8_ = new Line(25,44,2,_loc7_);
               _loc8_.scaleX = _loc6_;
               param2.addChild(_loc8_);
               this.box_16.push(_loc8_);
               if(_loc5_ < 4 || _loc5_ > 15 && _loc5_ < 20)
               {
                  _loc8_ = new TwoLineSprite(90,48,142,82,2,_loc7_);
                  _loc8_.scaleX = _loc6_;
                  param3.addChild(_loc8_);
                  this.box_8.push(_loc8_);
                  if(_loc5_ < 2 || _loc5_ > 15 && _loc5_ < 18)
                  {
                     _loc8_ = new Line(30,159,2,_loc7_);
                     _loc8_.scaleX = _loc6_;
                     param4.addChild(_loc8_);
                     this.box_4.push(_loc8_);
                  }
               }
            }
            _loc5_++;
         }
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
         return addChild(_loc7_) as UIBox;
      }
      
      private function freshState(param1:int, param2:int, param3:UIBox) : void
      {
         var _loc4_:Line = param3.getChildByName(param1.toString()) as Line;
         if(_loc4_)
         {
            _loc4_.updateState(param2);
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.resetBoxInfo();
         var _loc2_:int = 32;
         param1["info_32"].length > 0 && this.checkFreshData(this.box_32,param1["info_32"],-1,null,true);
         _loc2_ = param1["info_16"].length > 0 ? 16 : _loc2_;
         param1["info_16"].length > 0 && this.checkFreshData(this.box_16,param1["info_16"],32,this.ui32Box);
         _loc2_ = param1["info_8"].length > 0 ? 8 : _loc2_;
         param1["info_8"].length > 0 && this.checkFreshData(this.box_8,param1["info_8"],16,this.ui16Box,Boolean(param1["info_4"].length <= 0));
         this.updateLoseMC(param1["info_32"],_loc2_,this.ui32Box);
         _loc2_ = param1["info_4"].length > 0 ? 4 : _loc2_;
         if(param1["info_4"].length > 0)
         {
            this.checkFreshData(this.box_4,param1["info_4"],8,this.ui8Box);
         }
         _loc2_ = param1["info_2"].length > 0 ? 2 : _loc2_;
         param1["info_2"].length > 0 && this.checkFreshData([this.leftLine,this.rightLine],param1["info_2"],4,this.ui4Box);
         _loc2_ = param1["info_1"].length > 0 ? 1 : _loc2_;
         this.updateLoseMC(param1["info_8"],_loc2_,this.ui8Box);
         if(param1["info_1"].length > 0)
         {
            this.setChampion(param1["info_1"]);
         }
      }
      
      public function clearCheerInfo() : void
      {
         var _loc1_:int = int(this.box_8.length);
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            TwoLineSprite(this.box_8[_loc2_]).clearCheer();
            _loc2_++;
         }
      }
      
      private function setChampion(param1:Array) : void
      {
         if(int(this.leftLine.name) == int(param1[0].uid))
         {
            this.leftLine.updateState(Line.WIN);
         }
         else
         {
            this.rightLine.updateState(Line.WIN);
         }
         this.champSP.setData(param1[0]);
      }
      
      public function setStateData(param1:UserFightInfo, param2:UserFightInfo) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:UIBox = null;
         switch(param1.final_rank)
         {
            case 16:
               if(param2)
               {
                  this.checkFreshData(this.box_32,[param1,param2],32,null,true);
               }
               else
               {
                  this.checkFreshData(this.box_32,[param1],32,null,true);
               }
               this.checkFreshData(this.box_16,[param1],32,this.ui32Box);
               _loc3_ = AssetManager.getMc("challenge.LineLightMC");
               LineSprite(this.ui32Box.getChildByName(String(param1.uid))).playMC(_loc3_);
               break;
            case 8:
               this.checkFreshData(this.box_8,[param1],16,this.ui16Box,true);
               _loc3_ = AssetManager.getMc("challenge.LineLightMC");
               LineSprite(this.ui32Box.getChildByName(String(param1.uid))).playMC(_loc3_);
               break;
            case 4:
               this.checkFreshData(this.box_4,[param1],8,this.ui8Box);
               _loc3_ = AssetManager.getMc("challenge.BigLineLightMC");
               LineSprite(this.ui8Box.getChildByName(String(param1.uid))).playMC(_loc3_);
               break;
            case 2:
               this.checkFreshData([this.leftLine,this.rightLine],[param1],4,this.ui4Box);
               _loc3_ = AssetManager.getMc("challenge.BigLineLightMC");
               LineSprite(this.ui8Box.getChildByName(String(param1.uid))).playMC(_loc3_);
               break;
            case 1:
               this.setChampion([param1]);
               this.champSP.playMC();
         }
         if(param1.final_rank >= 8)
         {
            _loc4_ = this.ui32Box;
         }
         else
         {
            _loc4_ = this.ui8Box;
         }
         param2 && this.updateLoseMC([param2],param1.final_rank,_loc4_);
      }
      
      public function updateCheerInfo(param1:Array) : void
      {
         this.checkFreshData(this.box_8,param1,16);
      }
      
      private function checkFreshData(param1:Array, param2:Array, param3:int = -1, param4:UIBox = null, param5:Boolean = false) : void
      {
         var _loc9_:UserFightInfo = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:Line = null;
         var _loc6_:int = int(param2.length);
         var _loc7_:int = int(param1.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc6_)
         {
            _loc9_ = param2[_loc8_];
            _loc10_ = 32 / _loc7_;
            _loc11_ = _loc9_.order / _loc10_;
            Line(param1[_loc11_]).setData(_loc9_);
            param5 && Line(param1[_loc11_]).addListener();
            if(param4)
            {
               _loc12_ = Line.WIN;
               _loc13_ = Line(param4.getChildByName(String(_loc9_.uid)));
               if(_loc9_.final_rank == param3 || _loc9_.final_rank == 0)
               {
                  _loc12_ = Line.LOSE;
               }
               _loc13_ && _loc13_.updateState(_loc12_);
            }
            _loc8_++;
         }
      }
      
      private function updateLoseMC(param1:Array, param2:int, param3:UIBox) : void
      {
         var _loc6_:UserFightInfo = null;
         var _loc7_:LineSprite = null;
         var _loc4_:int = int(param1.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1[_loc5_];
            _loc7_ = param3.getChildByName(String(_loc6_.uid)) as LineSprite;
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
         this.clearData(this.box_32);
         this.clearData(this.box_16);
         this.clearData(this.box_8);
         this.clearData(this.box_4);
         this.leftLine.clearInfo();
         this.rightLine.clearInfo();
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

