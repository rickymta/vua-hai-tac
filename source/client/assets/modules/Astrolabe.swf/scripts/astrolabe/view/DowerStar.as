package astrolabe.view
{
   import astrolabe.events.AstrolabeEvent;
   import astrolabe.view.tips.DowerStarTips;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.user.AstrolabeConst;
   import game.data.user.AstrolabeNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   
   public class DowerStar extends ItemRender
   {
      
      private static const typeImgs:Dictionary = new Dictionary();
      
      DowerStar.initTypeImgs();
      
      private var _star:AstrolabeNode;
      
      private var coord:Point;
      
      private var starXMl:XML;
      
      private var background:MovieClip;
      
      private var levelUpBtn:DisplayObject;
      
      private var astrolabePlate:Object;
      
      private var type:UISkin;
      
      public function DowerStar()
      {
         super();
      }
      
      private static function initTypeImgs() : void
      {
         typeImgs["10"] = "AstrolabeStarType_BiFang";
         typeImgs["28"] = "AstrolabeStarType_BiFang";
         typeImgs["7"] = "AstrolabeStarType_BiGong";
         typeImgs["27"] = "AstrolabeStarType_BiGong";
         typeImgs["3"] = "AstrolabeStarType_LiLiang";
         typeImgs["4"] = "AstrolabeStarType_MinJie";
         typeImgs["11"] = "AstrolabeStarType_MoFang";
         typeImgs["30"] = "AstrolabeStarType_MoFang";
         typeImgs["8"] = "AstrolabeStarType_MoGong";
         typeImgs["29"] = "AstrolabeStarType_MoGong";
         typeImgs["1"] = "AstrolabeStarType_ShengMing";
         typeImgs["2"] = "AstrolabeStarType_ShengMing";
         typeImgs["9"] = "AstrolabeStarType_WuFang";
         typeImgs["26"] = "AstrolabeStarType_WuFang";
         typeImgs["6"] = "AstrolabeStarType_WuGong";
         typeImgs["25"] = "AstrolabeStarType_WuGong";
         typeImgs["5"] = "AstrolabeStarType_ZhiLi";
      }
      
      public function get star() : AstrolabeNode
      {
         return this._star;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         this._star = data.node;
         this.coord = data.coord as Point;
         this.starXMl = XmlManager.starts.elements().(@astId == this.star.id)[0];
         this.resetBg();
         this.x = this.coord.x;
         this.y = this.coord.y;
         this.mouseEnabled = false;
      }
      
      public function roll_over(param1:MouseEvent) : void
      {
         DowerStarTips.instance.show({
            "node":this.star,
            "starXMl":this.starXMl,
            "tipPoint":this.localToGlobal(new Point(41,0))
         });
      }
      
      protected function roll_out(param1:MouseEvent) : void
      {
         DowerStarTips.instance.hide();
      }
      
      protected function clickBtn(param1:MouseEvent) : void
      {
         if(this.star.state == AstrolabeConst.NOT_ACTIVE)
         {
            return;
         }
         var _loc2_:AstrolabeEvent = new AstrolabeEvent(AstrolabeEvent.LEVEUP_DOWERSTAR,{"starId":this.star.id});
         this.dispatchEvent(_loc2_);
      }
      
      public function updataState() : void
      {
         this.resetBg();
      }
      
      public function resetBg() : void
      {
         var arr:Array;
         var key:String;
         var k:String = null;
         var imgKey:String = null;
         this.mouseChildren = true;
         this.mouseEnabled = true;
         this.background && this.removeChild(this.background);
         switch(this.star.state)
         {
            case AstrolabeConst.NOT_ACTIVE:
               this.background = AssetManager.getMc("AstrolabeStartNotOpen");
               break;
            case AstrolabeConst.COULD_ACTIVE:
               this.background = AssetManager.getMc("AstrolabeStartCouldOpen");
               break;
            case AstrolabeConst.HAD_ACTIVE:
               this.background = AssetManager.getMc("AstrolabeStartMC_" + this.starXMl.@astImg);
         }
         this.background.x = 20;
         this.background.y = 25;
         this.addChildAt(this.background,0);
         if(this.levelUpBtn)
         {
            this.removeChild(this.levelUpBtn);
            this.levelUpBtn.removeEventListener(MouseEvent.CLICK,this.clickBtn);
            this.removeEventListener(MouseEvent.ROLL_OUT,this.roll_out);
            this.removeEventListener(MouseEvent.ROLL_OVER,this.roll_over);
         }
         if(this.starXMl.@astLevelLimit == this.star.level)
         {
            this.levelUpBtn = UIManager.getUISkin("AstrolabeDowerStarMax");
            this.mouseChildren = false;
         }
         else
         {
            this.levelUpBtn = new Button("",null,15,UIManager.getMultiUISkin("AstrolabeStartUpgrade"));
         }
         this.levelUpBtn.x = 21;
         this.levelUpBtn.y = 32;
         this.levelUpBtn.filters = null;
         this.addChildAt(this.levelUpBtn,1);
         this.levelUpBtn.addEventListener(MouseEvent.CLICK,this.clickBtn);
         this.addEventListener(MouseEvent.ROLL_OUT,this.roll_out);
         this.addEventListener(MouseEvent.ROLL_OVER,this.roll_over);
         if(this.star.state == AstrolabeConst.NOT_ACTIVE)
         {
            this.levelUpBtn.filters = [FilterLib.enbaleFilter];
            (this.levelUpBtn as Button).mouseChildren = false;
            (this.levelUpBtn as Button).mouseEnabled = false;
         }
         this.type && this.removeChild(this.type);
         this.type = null;
         arr = [String(this.starXMl.@astAttr1),String(this.starXMl.@astAttr2),String(this.starXMl.@astAttr3),String(this.starXMl.@astAttr4),String(this.starXMl.@astAttr5)];
         key = null;
         for each(k in arr)
         {
            if(k != "")
            {
               key = k;
               break;
            }
         }
         if(key != null)
         {
            XmlManager.starts.elements().(@astId == this.star.id)[0];
            imgKey = typeImgs[key] ? typeImgs[key] : typeImgs["1"];
            this.type = UIManager.getUISkin(imgKey);
            this.addChild(this.type);
            this.type.x = 5;
            this.type.y = -7;
         }
      }
   }
}

