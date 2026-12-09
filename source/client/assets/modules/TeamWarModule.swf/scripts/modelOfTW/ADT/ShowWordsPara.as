package modelOfTW.ADT
{
   import control.IInterface.IResueAble;
   import flash.geom.Point;
   
   public class ShowWordsPara implements IResueAble
   {
      
      public var txt:String;
      
      public var position:Point;
      
      public var speaker:String;
      
      public function ShowWordsPara()
      {
         super();
      }
      
      public function reset() : void
      {
         this.txt = "";
         this.position = null;
      }
      
      public function get reuseTime() : uint
      {
         return 0;
      }
      
      public function set reuseTime(param1:uint) : void
      {
      }
   }
}

